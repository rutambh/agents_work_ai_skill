<#
.SYNOPSIS
    Audit enrolled projects for brain binding, junction health, broken links, and path hygiene.

.DESCRIPTION
    Read-only. Checks each active project for:
    - project path and AGENTS.md existence
    - exactly one brain binding v2 block
    - legacy protocol block presence (reported, not changed)
    - broken markdown links
    - file:/// and C:\Users paths
    - skill junction
    - docs index presence
    - AGENTS.md size target

.PARAMETER ProjectId
    Audit a single project.

.PARAMETER Strict
    Exit 1 when issues are found.

.EXAMPLE
    .\audit.ps1
    .\audit.ps1 -ProjectId "Tithi_App"
    .\audit.ps1 -Strict
#>

param(
    [string]$ProjectId,
    [switch]$Strict
)

$ErrorActionPreference = "Stop"
$SkillRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$RegistryPath = Join-Path $SkillRoot "projects\registry.json"
. (Join-Path $PSScriptRoot "lib.ps1")

Write-Host ""
Write-Host "+=========================================================+" -ForegroundColor Cyan
Write-Host "|          Agents Work - Project Audit                     |" -ForegroundColor Cyan
Write-Host "+=========================================================+" -ForegroundColor Cyan
Write-Host ""

$registry = Get-Content $RegistryPath -Raw | ConvertFrom-Json

if ($registry.projects.Count -eq 0) {
    Write-Host "  [i] No projects enrolled." -ForegroundColor Yellow
    Write-Host ""
    exit 0
}

$targets = @()
if ($ProjectId) {
    $found = $registry.projects | Where-Object { $_.id -eq $ProjectId }
    if (-not $found) {
        Write-Host "  [X] Project '$ProjectId' not found in registry." -ForegroundColor Red
        exit 1
    }
    $targets = @($found)
} else {
    $targets = @($registry.projects | Where-Object { $_.active -eq $true })
}

$totalIssues = 0
$totalWarnings = 0

foreach ($project in $targets) {
    Write-Host "  +-- $($project.id)" -ForegroundColor Cyan
    Write-Host "  |   Path: $($project.path)" -ForegroundColor Gray

    $projectIssues = 0
    $projectWarnings = 0

    if (-not (Test-Path -LiteralPath $project.path)) {
        Write-Host "  |   [X] Project path missing" -ForegroundColor Red
        $projectIssues++
    } else {
        $agentsPath = Get-ProjectAgentsPath -ProjectPath $project.path
        if (-not (Test-Path -LiteralPath $agentsPath)) {
            Write-Host "  |   [X] AGENTS.md missing" -ForegroundColor Red
            $projectIssues++
        } else {
            $lines = (Get-Content -LiteralPath $agentsPath).Count
            Write-Host "  |   AGENTS.md: $lines lines" -ForegroundColor Gray
            if ($lines -gt 150) {
                Write-Host "  |   [!] Above the 150-line target - move depth into docs/" -ForegroundColor Yellow
                $projectWarnings++
            }

            $bindingVersion = Get-BindingVersion -AgentsPath $agentsPath
            if ($bindingVersion -eq $script:BrainVersion) {
                Write-Host "  |   [OK] binding $bindingVersion" -ForegroundColor Green
            } elseif ($bindingVersion) {
                Write-Host "  |   [!] binding $bindingVersion (expected $($script:BrainVersion))" -ForegroundColor Yellow
                $projectWarnings++
            } else {
                Write-Host "  |   [X] brain binding missing" -ForegroundColor Red
                $projectIssues++
            }

            $memoryCount = Get-ProjectMemoryBlockCount -AgentsPath $agentsPath
            if ($memoryCount -gt 0) {
                Write-Host "  |   [OK] project-memory block ($memoryCount) - project-owned" -ForegroundColor Green
            }

            $legacyCount = Get-LegacyBlockCount -AgentsPath $agentsPath
            if ($legacyCount -gt 0) {
                Write-Host "  |   [!] unrefined legacy protocol block ($legacyCount) - migrate to project-memory" -ForegroundColor Yellow
                $projectWarnings++
            }

            $brokenLinks = @(Get-BrokenLinks -ProjectPath $project.path)
            if ($brokenLinks.Count -eq 0) {
                Write-Host "  |   [OK] no broken links" -ForegroundColor Green
            } else {
                Write-Host "  |   [X] $($brokenLinks.Count) broken link(s)" -ForegroundColor Red
                foreach ($broken in $brokenLinks) {
                    Write-Host "  |       $($broken.Target) -> $($broken.Resolved)" -ForegroundColor DarkYellow
                }
                $projectIssues += $brokenLinks.Count
            }

            $absolutePaths = @(Get-AbsolutePathWarnings -AgentsPath $agentsPath)
            if ($absolutePaths.Count -gt 0) {
                Write-Host "  |   [!] machine-specific path(s): $($absolutePaths.Count)" -ForegroundColor Yellow
                foreach ($item in $absolutePaths) {
                    Write-Host "  |       $($item.Kind): $($item.Value)" -ForegroundColor DarkYellow
                }
                $projectWarnings++
            }
        }

        $targetSkillPath = Join-Path $project.path ".agents\skills\$script:SkillName"
        if (-not (Test-Path -LiteralPath $targetSkillPath)) {
            Write-Host "  |   [X] skill junction missing" -ForegroundColor Red
            $projectIssues++
        } else {
            $item = Get-Item -LiteralPath $targetSkillPath -Force
            if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
                Write-Host "  |   [OK] skill junction present" -ForegroundColor Green
            } else {
                Write-Host "  |   [!] skill folder is a copy, not a junction" -ForegroundColor Yellow
                $projectWarnings++
            }
        }

        $docsIndex = Join-Path $project.path "docs\INDEX.md"
        $rootIndex = Join-Path $project.path "INDEX.md"
        if ((Test-Path -LiteralPath $docsIndex) -or (Test-Path -LiteralPath $rootIndex)) {
            Write-Host "  |   [OK] docs index present" -ForegroundColor Green
        } else {
            Write-Host "  |   [!] no docs/INDEX.md or INDEX.md" -ForegroundColor Yellow
            $projectWarnings++
        }
    }

    $totalIssues += $projectIssues
    $totalWarnings += $projectWarnings
    $summaryColor = if ($projectIssues -gt 0) { "Red" } elseif ($projectWarnings -gt 0) { "Yellow" } else { "Green" }
    Write-Host "  +-- $projectIssues issue(s), $projectWarnings warning(s)" -ForegroundColor $summaryColor
    Write-Host ""
}

$summaryColor = if ($totalIssues -gt 0) { "Red" } elseif ($totalWarnings -gt 0) { "Yellow" } else { "Green" }
Write-Host "  Audit complete: $totalIssues issue(s), $totalWarnings warning(s)" -ForegroundColor $summaryColor
Write-Host ""

if ($Strict -and $totalIssues -gt 0) { exit 1 }
exit 0
