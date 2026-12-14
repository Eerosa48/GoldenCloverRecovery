# SessionStart on compact only. Ignore unrecognized input and let native recovery continue.
# Keep the reminder constant. Nothing from stdin or the checkout becomes instructions.
$ErrorActionPreference = 'Stop'
$document = $null
try {
    $root = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..'))
    $root = [IO.Path]::TrimEndingDirectorySeparator($root)
    if ([Environment]::CurrentDirectory -ine $root -or $env:GIT_DIR -or $env:GIT_WORK_TREE) { return }

    # Codex writes one UTF-8 JSON object and closes stdin. Bound parsing and memory use.
    [Console]::InputEncoding = [Text.UTF8Encoding]::new($false, $true)
    $buffer = [char[]]::new(8193)
    $length = [Console]::In.ReadBlock($buffer, 0, $buffer.Length)
    if ($length -eq 0 -or $length -eq $buffer.Length) { return }
    $document = [Text.Json.JsonDocument]::Parse([string]::new($buffer, 0, $length))
    $eventData = $document.RootElement
    $fields = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    foreach ($property in $eventData.EnumerateObject()) {
        if (!$fields.Add($property.Name) -or $property.Name -in 'agent_id', 'agent_type') { return }
    }
    if ($eventData.GetProperty('hook_event_name').GetString() -cne 'SessionStart' -or
        $eventData.GetProperty('source').GetString() -cne 'compact' -or
        [string]::IsNullOrWhiteSpace($eventData.GetProperty('session_id').GetString())) { return }

    $cwd = $eventData.GetProperty('cwd').GetString()
    if (![IO.Path]::IsPathFullyQualified($cwd) -or
        [IO.Path]::TrimEndingDirectorySeparator([IO.Path]::GetFullPath($cwd)) -ine $root) { return }
    if ((git.exe --no-optional-locks symbolic-ref --quiet HEAD 2>$null) -cne 'refs/heads/develop' -or
        $LASTEXITCODE -ne 0) { return }

    $reminder = 'After compaction, reread AGENTS.md and its required project documents. Verify the repository, develop, HEAD and all working changes. Reconcile outstanding work and approvals with the latest owner instructions. Check partial results before retries. Pause on ambiguity. No additional authorization is granted.'
    $outputData = @{ hookEventName = 'SessionStart'; additionalContext = $reminder }
    [Console]::Out.WriteLine((ConvertTo-Json -Compress -InputObject @{ hookSpecificOutput = $outputData }))
}
catch {
    # Never echo parse errors, paths or hook inputs.
    return
}
finally {
    if ($null -ne $document) { $document.Dispose() }
}
