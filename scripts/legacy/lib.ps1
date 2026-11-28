# Shared helpers for the agents-work-protocol scripts.
# ASCII-only by design: Windows PowerShell 5.1 may read UTF-8 scripts as ANSI.

$script:SkillName = "agents_work_protocol_skill"
$script:BrainVersion = "v2"
$script:BrainMarkerBegin = "<!-- BEGIN: agents-work-protocol:brain v2 -->"
$script:BrainMarkerEnd = "<!-- END: agents-work-protocol:brain v2 -->"

function Get-BrainBlock {
    return (@'
<!-- BEGIN: agents-work-protocol:brain v2 -->
## Agent Brain (managed - do not edit by hand)
Central brain: `.agents/skills/agents_work_protocol_skill/AGENTS.md`
Read order: this file -> central brain -> `SKILL.md` -> `INDEX.md` -> only the `reference/*.md` the task needs.
If the brain path is missing: STOP and ask the user to run `enroll.ps1`; do not improvise.
Fallback rules: read docs first; ask before coding; plan multi-file work; never overwrite user content; never write secrets.
Any `project-memory` blocks below are project-owned; leave them intact.
<!-- END: agents-work-protocol:brain v2 -->
'@).TrimEnd("`r", "`n")
}

function Convert-ToLineEndings {
    param(
        [Parameter(Mandatory = $true)][string]$Text,
        [Parameter(Mandatory = $true)][string]$NewLine
    )
    $normalized = $Text -replace "`r`n", "`n"
    return ($normalized -replace "`n", $NewLine)
}

function Read-TextFile {
    param([Parameter(Mandatory = $true)][string]$Path)
    return [System.IO.File]::ReadAllText($Path)
}

function Write-TextFile {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][string]$Text
    )

    $hasBom = $false
    if (Test-Path -LiteralPath $Path) {
        $bytes = [System.IO.File]::ReadAllBytes($Path)
        $hasBom = ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF)
    }

    $encoding = New-Object System.Text.UTF8Encoding($hasBom)
    [System.IO.File]::WriteAllText($Path, $Text, $encoding)
}

function Get-ProjectAgentsPath {
    param([Parameter(Mandatory = $true)][string]$ProjectPath)
    return (Join-Path $ProjectPath "AGENTS.md")
}

function Get-BindingVersion {
    param([Parameter(Mandatory = $true)][string]$AgentsPath)

    if (-not (Test-Path -LiteralPath $AgentsPath)) { return $null }
    $text = Read-TextFile -Path $AgentsPath
    $match = [regex]::Match($text, '<!--\s*BEGIN:\s*agents-work-protocol:brain\s+(v\d+)\s*-->')
    if ($match.Success) { return $match.Groups[1].Value }
    if ($text -match '<!--\s*BEGIN:\s*agents-work-protocol:brain\s*-->') { return "unversioned" }
    return $null
}

function Get-BindingStatus {
    param([Parameter(Mandatory = $true)][string]$AgentsPath)

    if (-not (Test-Path -LiteralPath $AgentsPath)) { return "missing-file" }
    $text = Read-TextFile -Path $AgentsPath
    $begin = ([regex]::Matches($text, [regex]::Escape($script:BrainMarkerBegin))).Count
    $end = ([regex]::Matches($text, [regex]::Escape($script:BrainMarkerEnd))).Count

    if ($begin -eq 0 -and $end -eq 0) {
        if (Get-BindingVersion -AgentsPath $AgentsPath) { return "other-version" }
        return "missing"
    }
    if ($begin -ne 1 -or $end -ne 1) { return "malformed" }
    return "ok"
}

function Get-ProjectMemoryBlockCount {
    param([Parameter(Mandatory = $true)][string]$AgentsPath)

    if (-not (Test-Path -LiteralPath $AgentsPath)) { return 0 }
    $text = Read-TextFile -Path $AgentsPath
    return ([regex]::Matches($text, '<!--\s*BEGIN:\s*project-memory\s*-->')).Count
}

function Get-LegacyBlockCount {
    param([Parameter(Mandatory = $true)][string]$AgentsPath)

    if (-not (Test-Path -LiteralPath $AgentsPath)) { return 0 }
    $text = Read-TextFile -Path $AgentsPath
    return ([regex]::Matches($text, '<!--\s*BEGIN:\s*agents-work-protocol(?!:brain)')).Count
}

function Set-BindingBlock {
    param(
        [Parameter(Mandatory = $true)][string]$AgentsPath,
        [switch]$CreateIfMissing,
        [string]$ProjectId
    )

    $block = Get-BrainBlock

    if (-not (Test-Path -LiteralPath $AgentsPath)) {
        if (-not $CreateIfMissing) { return "missing-file" }

        $name = if ($ProjectId) { $ProjectId } else { Split-Path -Leaf (Split-Path -Parent $AgentsPath) }
        $skeleton = @"
# $name - Agent Context

$block

## Project Snapshot
Core idea (owner's words): "not yet documented"
Stack: not yet documented
Run/build/test: not yet documented
Out of scope: not yet documented

## Context Sources (project MD files/documents)
| Path | Read when |
|---|---|
| ``docs/INDEX.md`` | Navigation hub - read first |

## Key Conventions & Constraints
- not yet documented

## Lessons & Common Fixes
[area] symptom -> root cause -> fix

## User Workstyle
- not yet documented

## Plans Index
| Date | Task (plans/ folder) | Tracks | Status |
|---|---|---|---|
"@
        Write-TextFile -Path $AgentsPath -Text $skeleton
        return "created"
    }

    $text = Read-TextFile -Path $AgentsPath
    $crlfCount = ([regex]::Matches($text, "`r`n")).Count
    $lfCount = ([regex]::Matches($text, "(?<!`r)`n")).Count
    $newline = if ($crlfCount -gt $lfCount) { "`r`n" } else { "`n" }
    $block = Convert-ToLineEndings -Text $block -NewLine $newline
    $pattern = '(?s)<!--\s*BEGIN:\s*agents-work-protocol:brain[^>]*-->.*?<!--\s*END:\s*agents-work-protocol:brain[^>]*-->'
    $blockMatches = [regex]::Matches($text, $pattern)

    if ($blockMatches.Count -gt 1) { return "duplicate" }

    if ($blockMatches.Count -eq 1) {
        $match = $blockMatches[0]
        $newText = $text.Substring(0, $match.Index) + $block + $text.Substring($match.Index + $match.Length)
        if ($newText -eq $text) { return "unchanged" }
        Write-TextFile -Path $AgentsPath -Text $newText
        return "updated"
    }

    $title = [regex]::Match($text, '\A(# .+?)(\r?\n)')
    if ($title.Success) {
        $rest = $text.Substring($title.Length)
        $rest = [regex]::Replace($rest, '^(\r?\n)+', '')
        $newText = $title.Value + $newline + $block + $newline + $newline + $rest
    } else {
        $newText = $block + $newline + $newline + $text
    }

    Write-TextFile -Path $AgentsPath -Text $newText
    return "injected"
}

function Test-BrainPath {
    param([Parameter(Mandatory = $true)][string]$ProjectPath)
    $brainPath = Join-Path $ProjectPath ".agents\skills\agents_work_protocol_skill\AGENTS.md"
    return (Test-Path -LiteralPath $brainPath)
}

function Get-BrokenLinks {
    param([Parameter(Mandatory = $true)][string]$ProjectPath)

    $agentsPath = Get-ProjectAgentsPath -ProjectPath $ProjectPath
    if (-not (Test-Path -LiteralPath $agentsPath)) { return @() }

    $text = Read-TextFile -Path $agentsPath
    $results = New-Object System.Collections.ArrayList

    foreach ($match in [regex]::Matches($text, '\]\(([^)]+)\)')) {
        $target = $match.Groups[1].Value.Trim()
        if ($target -match '^(https?|mailto|tel|#)') { continue }
        if ($target -match '^<(.+)>$') { $target = $Matches[1] }
        $target = ($target -split '\s+"')[0].Trim()

        if ($target -match '^file:///') {
            try { $resolved = ([Uri]$target).LocalPath } catch { $resolved = $target.Replace('file:///', '') }
        } elseif ($target -match '^[A-Za-z]:[\\/]') {
            $resolved = $target
        } else {
            $resolved = Join-Path $ProjectPath $target
        }

        if (-not (Test-Path -LiteralPath $resolved)) {
            [void]$results.Add([PSCustomObject]@{
                Target   = $target
                Resolved = $resolved
                Kind     = "link"
            })
        }
    }

    foreach ($match in [regex]::Matches($text, 'file:///[^\s\)\]`]+')) {
        $target = $match.Value
        try { $resolved = ([Uri]$target).LocalPath } catch { $resolved = $target.Replace('file:///', '') }
        if (-not (Test-Path -LiteralPath $resolved)) {
            $alreadyFound = $false
            foreach ($existing in $results) {
                if ($existing.Target -eq $target) { $alreadyFound = $true; break }
            }
            if (-not $alreadyFound) {
                [void]$results.Add([PSCustomObject]@{
                    Target   = $target
                    Resolved = $resolved
                    Kind     = "file-uri"
                })
            }
        }
    }

    return $results.ToArray()
}

function Get-AbsolutePathWarnings {
    param([Parameter(Mandatory = $true)][string]$AgentsPath)

    if (-not (Test-Path -LiteralPath $AgentsPath)) { return @() }

    $text = Read-TextFile -Path $AgentsPath
    $results = New-Object System.Collections.ArrayList

    foreach ($match in [regex]::Matches($text, 'file:///[^\s\)\]`]+')) {
        [void]$results.Add([PSCustomObject]@{ Kind = "file-uri"; Value = $match.Value })
    }

    foreach ($match in [regex]::Matches($text, '[Cc]:[\\/]Users[\\/][^\s\)\]`]+')) {
        [void]$results.Add([PSCustomObject]@{ Kind = "user-profile"; Value = $match.Value })
    }

    return $results.ToArray()
}
