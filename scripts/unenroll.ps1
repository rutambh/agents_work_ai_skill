<#
.SYNOPSIS
    Remove a project from the centralized agents-work skill system.

.DESCRIPTION
    Removes the symlink (or copied skill folder) from the target project's
    .agents/skills/ directory and marks it inactive in the registry.

.PARAMETER ProjectId
    The project identifier to unenroll. Must match an entry in registry.json.

.PARAMETER Purge
    If set, also deletes the project config from projects/<id>/.

.EXAMPLE
    .\unenroll.ps1 -ProjectId "myapp-flutter"
    .\unenroll.ps1 -ProjectId "myapp-flutter" -Purge
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectId,

    [switch]$Purge
)

# -- Setup -----------------------------------------------------------------

$ErrorActionPreference = "Stop"
$SkillRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$RegistryPath = Join-Path $SkillRoot "projects\registry.json"
$SkillName = "agents_work_protocol_skill"

Write-Host ""
Write-Host "+=========================================================+" -ForegroundColor Cyan
Write-Host "|          Agents Work - Project Unenrollment              |" -ForegroundColor Cyan
Write-Host "+=========================================================+" -ForegroundColor Cyan
Write-Host ""

# -- Find project in registry ---------------------------------------------

$registry = Get-Content $RegistryPath -Raw | ConvertFrom-Json

$project = $null
$projectIndex = -1
for ($i = 0; $i -lt $registry.projects.Count; $i++) {
    if ($registry.projects[$i].id -eq $ProjectId) {
        $project = $registry.projects[$i]
        $projectIndex = $i
        break
    }
}

if (-not $project) {
    Write-Host "  [X] Project '$ProjectId' not found in registry." -ForegroundColor Red
    Write-Host ""
    Write-Host "  Enrolled projects:" -ForegroundColor Gray
    foreach ($p in $registry.projects) {
        $icon = if ($p.active) { "[*]" } else { "[ ]" }
        Write-Host "    $icon $($p.id) - $($p.path)" -ForegroundColor Gray
    }
    Write-Host ""
    exit 1
}

Write-Host "  Project:  $ProjectId" -ForegroundColor White
Write-Host "  Path:     $($project.path)" -ForegroundColor Gray
Write-Host ""

# -- Remove symlink/copy from project -------------------------------------

$TargetSkillPath = Join-Path $project.path ".agents\skills\$SkillName"

if (Test-Path $TargetSkillPath) {
    $item = Get-Item $TargetSkillPath -Force
    
    if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
        # It's a symlink - remove just the link, not the target
        $item.Delete()
        Write-Host "  [OK] Removed symlink from project" -ForegroundColor Green
    } else {
        # It's a copied folder - remove it
        Remove-Item -Path $TargetSkillPath -Recurse -Force
        Write-Host "  [OK] Removed copied skill folder from project" -ForegroundColor Green
    }
} else {
    Write-Host "  [i] Skill folder not found in project (already removed?)" -ForegroundColor Yellow
}

# Clean up empty .agents/skills/ directory if nothing else is there
$SkillsDir = Join-Path $project.path ".agents\skills"
if ((Test-Path $SkillsDir) -and ((Get-ChildItem $SkillsDir -Force).Count -eq 0)) {
    Remove-Item $SkillsDir -Force
    Write-Host "  [OK] Cleaned up empty .agents/skills/ directory" -ForegroundColor Green
    
    $AgentsDir = Join-Path $project.path ".agents"
    if ((Test-Path $AgentsDir) -and ((Get-ChildItem $AgentsDir -Force).Count -eq 0)) {
        Remove-Item $AgentsDir -Force
        Write-Host "  [OK] Cleaned up empty .agents/ directory" -ForegroundColor Green
    }
}

# -- Update registry -------------------------------------------------------

$registry.projects[$projectIndex].active = $false
$registry | ConvertTo-Json -Depth 10 | Set-Content $RegistryPath -Encoding UTF8
Write-Host "  [OK] Marked inactive in registry" -ForegroundColor Green

# -- Purge project config if requested ------------------------------------

if ($Purge) {
    $ProjectConfigDir = Join-Path $SkillRoot "projects\$ProjectId"
    if (Test-Path $ProjectConfigDir) {
        Remove-Item -Path $ProjectConfigDir -Recurse -Force
        Write-Host "  [OK] Purged project config from projects/$ProjectId/" -ForegroundColor Green
    }
}

# -- Summary ---------------------------------------------------------------

Write-Host ""
Write-Host "  +============================================+" -ForegroundColor Green
Write-Host "  |  [OK] Project '$ProjectId' unenrolled      |" -ForegroundColor Green
Write-Host "  +============================================+" -ForegroundColor Green
Write-Host ""
