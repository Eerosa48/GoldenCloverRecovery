# Run from the local project root on develop. Synthetic inputs only. No Codex calls.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).Path
if ($root -ine (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path -or
    (git.exe --no-optional-locks branch --show-current) -cne 'develop') {
    throw 'Run in the project root on develop.'
}
$config = Get-Content -LiteralPath '.codex/hooks.json' -Raw | ConvertFrom-Json -AsHashtable
$group = $config.hooks.SessionStart[0]
$handler = $group.hooks[0]
if ($config.hooks.Count -ne 1 -or $config.hooks.SessionStart.Count -ne 1 -or
    $group.matcher -cne '^compact$' -or $group.hooks.Count -ne 1 -or
    $handler.type -cne 'command' -or $handler.command -cne 'true' -or $handler.async -or
    $handler.timeout -ne 5 -or !$handler.commandWindows.Contains('Restore-ProjectContext.ps1')) {
    throw 'Unexpected hook registration.'
}

# Test the reviewed file directly. Never evaluate a command read from configuration.
$restore = Join-Path $PSScriptRoot 'Restore-ProjectContext.ps1'
$source = [IO.File]::ReadAllText($restore)
$pins = foreach ($ending in "`n", "`r`n") {
    $bytes = [Text.Encoding]::UTF8.GetBytes($source.ReplaceLineEndings($ending))
    [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($bytes))
}
if (!$handler.commandWindows.Contains(("-cin '{0}','{1}'" -f $pins[0], $pins[1])) -or
    (Get-FileHash -LiteralPath $restore -Algorithm SHA256).Hash -cnotin $pins) {
    throw "Review script contents and encoding before trusting any update. LF and CRLF hashes: $($pins -join ', ')"
}
$example = @{
    hook_event_name = 'SessionStart'; source = 'compact'; cwd = $root; session_id = 'fixture'
    model = 'fixture-model'; transcript_path = $null; permission_mode = 'default'
}
$valid = ConvertTo-Json -Compress -InputObject $example
$marker = 'DO-NOT-ECHO-FIXTURE'
$marked = $example.Clone()
$marked.transcript_path = $marker
$marked.session_id = $marker
$marked.model = $marker
$positive = @($valid, (ConvertTo-Json -Compress -InputObject $marked))
$negative = @('', '{', '[]', '{}', ($valid.PadRight(8193)), ('{"source":"startup",' + $valid.Substring(1)))
foreach ($change in @(
    @{ source = 'startup' }, @{ source = 'resume' }, @{ source = 'fork' },
    @{ source = 'clear' }, @{ source = 'COMPACT' }, @{ hook_event_name = 'Stop' },
    @{ cwd = $PSScriptRoot }, @{ cwd = '.' }, @{ session_id = '' }, @{ agent_id = 'child' }
)) {
    $copy = $example.Clone()
    foreach ($key in $change.Keys) { $copy[$key] = $change[$key] }
    $negative += ConvertTo-Json -Compress -InputObject $copy
}
$message = $null
$baselineErrors = @(pwsh.exe -NoLogo -NoProfile -NonInteractive -Command 'exit 0' 2>&1)
if ($baselineErrors.Count) { Write-Warning 'PowerShell also emits stderr at startup with an empty command.' }
$times = foreach ($case in ($positive + $negative)) {
    $timer = [Diagnostics.Stopwatch]::StartNew()
    $result = @($case | pwsh.exe -NoLogo -NoProfile -NonInteractive -File $restore 2>&1)
    $timer.Stop()
    if ($LASTEXITCODE -ne 0 -or $timer.Elapsed.TotalSeconds -ge $handler.timeout) {
        throw 'Recovery command failed or exceeded the configured time budget.'
    }
    $errors = @($result | Where-Object { $_ -is [Management.Automation.ErrorRecord] })
    if (($errors -join "`n") -cne ($baselineErrors -join "`n")) { throw 'Unexpected stderr.' }
    $stdout = @($result | Where-Object { $_ -is [string] })
    if ($case -cin $positive) {
        if ($stdout.Count -ne 1 -or $stdout[0].Contains($marker)) { throw 'Expected one safe response.' }
        $response = ConvertFrom-Json -AsHashtable -InputObject $stdout[0]
        $body = $response.hookSpecificOutput
        if ($response.Count -ne 1 -or $body.Count -ne 2 -or $body.hookEventName -cne 'SessionStart' -or
            $body.additionalContext -cnotmatch 'AGENTS\.md.*develop.*approvals.*before retries' -or
            ($message -and $message -cne $body.additionalContext)) { throw 'Unexpected reminder.' }
        $message = $body.additionalContext
    } elseif ($stdout.Count) { throw 'Expected silent fallback.' }
    $timer.ElapsedMilliseconds
}
$timing = $times | Measure-Object -Minimum -Maximum
"Recovery checks passed: $($times.Count) processes, $($timing.Minimum) to $($timing.Maximum) ms."

# These are independent synthetic fixtures. A real hook supplies no native display or cycle.
$request = @{
    hook_event_name = 'PostModelRequest'; kind = 'sampling'; status = 'completed'; attempt_number = 1
    thread_id = 'root'; turn_id = 'turn'; request_id = 'request'; model = 'fixture'
    token_usage = @{ total_tokens = 2340 }
}
$reference = @{
    thread_id = 'root'; turn_id = 'turn'; request_id = 'request'; model = 'fixture'
    cycle = 'current'; verifiedWindow = 10000; nativeUsedPercent = 23
}
$compare = Join-Path $PSScriptRoot 'Compare-ContextSample.ps1'
$seen = [Collections.Generic.HashSet[string]]::new()
$cases = @(
    @{ sample = @{ status = 'failed' } }, @{ sample = @{ status = 'cancelled' } },
    @{ sample = @{ kind = 'foreground_compaction' } }, @{ sample = @{ kind = 'background_compaction' } },
    @{ sample = @{ thread_id = 'other' } }, @{ sample = @{ agent_id = 'child' } },
    @{ sample = @{ model = 'different' } }, @{ sample = @{ turn_id = 'previous' } },
    @{ sample = @{ request_id = 'stale' } }, @{ sample = @{ attempt_number = 2 } },
    @{ sample = @{ token_usage = $null } }, @{ sample = @{ token_usage = @{ total_tokens = '2340' } } },
    @{ sample = @{ token_usage = @{ total_tokens = 2350 } } }, @{ expectedCycle = 'after-compact' },
    @{ native = @{ verifiedWindow = 0 } }, @{ native = @{ verifiedWindow = $null } },
    @{ native = @{ nativeUsedPercent = $null } }, @{ native = @{ nativeUsedPercent = 101 } },
    @{ native = @{ nativeUsedPercent = 25 }; expected = 'Different' },
    @{ expected = 'WithinRounding' }, @{ expected = 'Duplicate' }
)
foreach ($case in $cases) {
    $sample = $request.Clone()
    $native = $reference.Clone()
    foreach ($key in $case.sample.Keys) { $sample[$key] = $case.sample[$key] }
    foreach ($key in $case.native.Keys) { $native[$key] = $case.native[$key] }
    if ($case.expectedCycle) { $native.cycle = $case.expectedCycle }
    if ($case.expected -ne 'Duplicate') { $seen.Clear() }
    $actual = & $compare -Request $sample -Checkpoint $native -SampleCycle 'current' -Seen $seen
    if ($actual -cne ($case.expected ?? 'Unknown')) { throw "Diagnostic check failed at case $([array]::IndexOf($cases, $case) + 1)." }
}
"Offline diagnostic checks passed: $($cases.Count) synthetic cases."
