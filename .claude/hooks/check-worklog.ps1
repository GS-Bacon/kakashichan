# check-worklog.ps1
# PreToolUse hook: before `git push`, verify WORKLOG.md is included in the
# commits being pushed. If not, deny the tool call.
# ASCII-only on purpose: Windows PowerShell 5.1 reads BOM-less .ps1 as the
# system ANSI codepage, so non-ASCII here would corrupt the script.
# jq-free: uses ConvertFrom-Json.

$ErrorActionPreference = 'SilentlyContinue'

# 1. Read stdin JSON and extract the command to be run.
$raw = [Console]::In.ReadToEnd()
$cmd = ''
try {
    $cmd = ($raw | ConvertFrom-Json).tool_input.command
} catch {
    $cmd = ''
}

# Guard: do nothing (allow) unless this is a git push.
if ($cmd -notmatch 'git\s+push') {
    exit 0
}

# 2. Collect the files changed in the commits about to be pushed.
$upstream = git rev-parse --abbrev-ref '@{u}' 2>$null
if ($LASTEXITCODE -eq 0 -and $upstream) {
    $files = git diff --name-only '@{u}..HEAD' 2>$null
} else {
    # No upstream (e.g. first push): consider all commits on this branch.
    $files = git log --pretty=format: --name-only 2>$null
}

# 3. Deny if WORKLOG.md is not among the changed files.
# Use @(...) -match (returns matching elements) so empty/null file lists
# are handled correctly: -not @() and -not $null are both $true.
$hasWorklog = @($files) -match 'WORKLOG\.md'
if (-not $hasWorklog) {
    $deny = @{
        hookSpecificOutput = @{
            hookEventName            = 'PreToolUse'
            permissionDecision       = 'deny'
            permissionDecisionReason = 'Update WORKLOG.md with a section for this push before pushing. (push mae ni WORKLOG.md wo tsuiki shite kudasai)'
        }
    }
    $deny | ConvertTo-Json -Compress -Depth 5
    exit 0
}

# WORKLOG.md is present: allow.
exit 0
