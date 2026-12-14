# Offline diagnostic only. Never register this as a hook. Supply sanitized in-memory
# aliases and a separate native checkpoint. No file, transcript, network or UI access.
param(
    [hashtable] $Request,
    [hashtable] $Checkpoint,
    [string] $SampleCycle,
    [Collections.Generic.HashSet[string]] $Seen
)

# A single turn can contain many requests. The caller must establish the active
# root request, model and compaction cycle independently of the candidate.
if (!$Request -or !$Checkpoint -or $null -eq $Seen -or $Checkpoint.cycle -isnot [string] -or
    [string]::IsNullOrWhiteSpace($SampleCycle) -or $SampleCycle -cne $Checkpoint.cycle) {
    return 'Unknown'
}
foreach ($key in 'thread_id', 'turn_id', 'request_id', 'model') {
    if ($Request[$key] -isnot [string] -or [string]::IsNullOrWhiteSpace($Request[$key]) -or
        $Checkpoint[$key] -isnot [string] -or $Request[$key] -cne $Checkpoint[$key]) {
        return 'Unknown'
    }
}
if ($Request.hook_event_name -isnot [string] -or $Request.hook_event_name -cne 'PostModelRequest' -or
    $Request.status -isnot [string] -or $Request.status -cne 'completed' -or
    $Request.kind -isnot [string] -or $Request.kind -cne 'sampling' -or
    $Request.ContainsKey('agent_id') -or $Request.ContainsKey('agent_type') -or
    $Request.token_usage -isnot [hashtable]) { return 'Unknown' }

# Request totals cannot establish the denominator. Never infer it from a model
# name, a cumulative counter or another thread. Compare without reporting a ratio.
$count = $Request.token_usage.total_tokens
$window = $Checkpoint.verifiedWindow
$native = $Checkpoint.nativeUsedPercent
foreach ($value in $Request.attempt_number, $count, $window, $native) {
    if ($value -isnot [int] -and $value -isnot [long]) { return 'Unknown' }
}
if ($Request.attempt_number -ne 1 -or $count -le 0 -or $window -le 0 -or
    $count -gt $window -or $native -lt 0 -or $native -gt 100) {
    return 'Unknown'
}
if (!$Seen.Add($Request.request_id)) { return 'Duplicate' }

# A half-point tie requires knowledge of the UI rounding rule.
$difference = [Math]::Abs(100 * [decimal]$count - [decimal]$native * $window)
if (2 * $difference -eq $window) { return 'Unknown' }
if (2 * $difference -lt $window) { return 'WithinRounding' }
return 'Different'
