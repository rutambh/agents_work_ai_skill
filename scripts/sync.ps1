<#
.SYNOPSIS
    Sync the centralized skill to all enrolled projects (or a specific one).

.DESCRIPTION
    For projects enrolled with -UseCopy, this re-copies the latest skill files.
    For symlinked projects, it verifies the symlink is still intact.
    Optionally syncs all projects or just one.

.PARAMETER ProjectId
    Sync a specific project. If omitted, syncs ALL active projects.

.PARAMETER Force
    Force re-sync even for symlinked projects (re-creates broken symlinks).

.EXAMPLE
    .\sync.ps1                          # sync all active projects
    .\sync.ps1 -ProjectId "myapp"       # sync one project
    .\sync.ps1 -Force                   # re-create broken symlinks too
#>

param(
    [string]$ProjectId,
    [switch]$Force
)

# -- Setup -----------------------------------------------------------------

$ErrorActionPreference = "Stop"
$SkillRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$RegistryPath = Join-Path $SkillRoot "projects\registry.json"
$SkillName = "agents_work_protocol_skill"
$ExcludeDirs = @(".git", "projects", "scripts")
. (Join-Path $PSScriptRoot "lib.ps1")

Write-Host ""
Write-Host "+=========================================================+" -ForegroundColor Cyan
Write-Host "|          Agents Work - Skill Sync                        |" -ForegroundColor Cyan
Write-Host "+=========================================================+" -ForegroundColor Cyan
Write-Host ""

# -- Load registry ---------------------------------------------------------

$registry = Get-Content $RegistryPath -Raw | ConvertFrom-Json

if ($registry.projects.Count -eq 0) {
    Write-Host "  [i] No projects enrolled. Use enroll.ps1 first." -ForegroundColor Yellow
    Write-Host ""
    exit 0
}

# Filter to specific project or all active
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

if ($targets.Count -eq 0) {
    Write-Host "  [i] No active projects to sync." -ForegroundColor Yellow
    Write-Host ""
    exit 0
}

Write-Host "  Syncing $($targets.Count) project(s)..." -ForegroundColor White
Write-Host ""

# -- Sync each project -----------------------------------------------------

$successCount = 0
$failCount = 0

foreach ($project in $targets) {
    Write-Host "  +-- $($project.id)" -ForegroundColor Cyan
    Write-Host "  |   Path: $($project.path)" -ForegroundColor Gray
    
    $TargetSkillPath = Join-Path $project.path ".agents\skills\$SkillName"
    
    # Check if project path still exists
    if (-not (Test-Path $project.path)) {
        Write-Host "  |   [X] Project path no longer exists!" -ForegroundColor Red
        Write-Host "  +-- SKIPPED" -ForegroundColor Red
        $failCount++
        Write-Host ""
        continue
    }
    
    if ($project.method -eq "copy") {
        # -- Copy mode: re-copy all skill files --
        
        if (Test-Path $TargetSkillPath) {
            Remove-Item -Path $TargetSkillPath -Recurse -Force
        }
        
        $TargetSkillsDir = Join-Path $project.path ".agents\skills"
        if (-not (Test-Path $TargetSkillsDir)) {
            New-Item -ItemType Directory -Path $TargetSkillsDir -Force | Out-Null
        }
        
        New-Item -ItemType Directory -Path $TargetSkillPath -Force | Out-Null
        
        Get-ChildItem -Path $SkillRoot -Force | Where-Object {
            $_.Name -notin $ExcludeDirs
        } | ForEach-Object {
            if ($_.PSIsContainer) {
                Copy-Item -Path $_.FullName -Destination (Join-Path $TargetSkillPath $_.Name) -Recurse -Force
            } else {
                Copy-Item -Path $_.FullName -Destination (Join-Path $TargetSkillPath $_.Name) -Force
            }
        }
        
        Write-Host "  |   [OK] Re-copied skill files" -ForegroundColor Green
        $successCount++
        
    } else {
        # -- Symlink mode: verify or re-create --
        
        if (Test-Path $TargetSkillPath) {
            $item = Get-Item $TargetSkillPath -Force
            if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
                # Symlink exists - verify target
                $linkTarget = $item.Target
                if ($linkTarget -eq $SkillRoot -or $linkTarget -contains $SkillRoot) {
                    Write-Host "  |   [OK] Symlink intact -> $SkillRoot" -ForegroundColor Green
                    $successCount++
                } else {
                    Write-Host "  |   [!] Symlink points to wrong target: $linkTarget" -ForegroundColor Yellow
                    if ($Force) {
                        $item.Delete()
                        New-Item -ItemType SymbolicLink -Path $TargetSkillPath -Target $SkillRoot -Force | Out-Null
                        Write-Host "  |   [OK] Re-created symlink" -ForegroundColor Green
                        $successCount++
                    } else {
                        Write-Host "  |   Use -Force to re-create" -ForegroundColor Yellow
                        $failCount++
                    }
                }
            } else {
                Write-Host "  |   [!] Found folder (not symlink) - may have been enrolled with -UseCopy" -ForegroundColor Yellow
                if ($Force) {
                    Remove-Item -Path $TargetSkillPath -Recurse -Force
                    New-Item -ItemType SymbolicLink -Path $TargetSkillPath -Target $SkillRoot -Force | Out-Null
                    Write-Host "  |   [OK] Replaced with symlink" -ForegroundColor Green
                    $successCount++
                } else {
                    Write-Host "  |   Use -Force to replace with symlink" -ForegroundColor Yellow
                    $failCount++
                }
            }
        } else {
            # Symlink missing - re-create
            Write-Host "  |   [!] Symlink missing" -ForegroundColor Yellow
            
            $TargetSkillsDir = Join-Path $project.path ".agents\skills"
            if (-not (Test-Path $TargetSkillsDir)) {
                New-Item -ItemType Directory -Path $TargetSkillsDir -Force | Out-Null
            }
            
            try {
                New-Item -ItemType SymbolicLink -Path $TargetSkillPath -Target $SkillRoot -Force | Out-Null
                Write-Host "  |   [OK] Re-created symlink" -ForegroundColor Green
                $successCount++
            } catch {
                Write-Host "  |   [X] Failed to create symlink (need admin?)" -ForegroundColor Red
                $failCount++
            }
        }
    }
    
    # -- Refresh the central brain binding (project content is untouched) --
    $AgentsPath = Get-ProjectAgentsPath -ProjectPath $project.path
    $bindingResult = Set-BindingBlock -AgentsPath $AgentsPath -ProjectId $project.id

    switch ($bindingResult) {
        "injected" {
            Write-Host "  |   [OK] Injected brain binding v2" -ForegroundColor Green
        }
        "updated" {
            Write-Host "  |   [OK] Refreshed brain binding v2" -ForegroundColor Green
        }
        "unchanged" {
            Write-Host "  |   [i] Brain binding v2 already current" -ForegroundColor Gray
        }
        "missing-file" {
            Write-Host "  |   [!] AGENTS.md missing - run enroll.ps1 for this project" -ForegroundColor Yellow
            $failCount++
        }
        "duplicate" {
            Write-Host "  |   [!] Multiple brain binding blocks found - resolve manually" -ForegroundColor Yellow
            $failCount++
        }
    }

    $brokenLinks = @(Get-BrokenLinks -ProjectPath $project.path)
    if ($brokenLinks.Count -eq 0) {
        Write-Host "  |   [OK] No broken links" -ForegroundColor Green
    } else {
        Write-Host "  |   [!] $($brokenLinks.Count) broken link(s) - run audit.ps1" -ForegroundColor Yellow
    }

    Write-Host "  +-- DONE" -ForegroundColor Cyan
    Write-Host ""
}

# -- Summary ---------------------------------------------------------------

$color = if ($failCount -eq 0) { "Green" } else { "Yellow" }
Write-Host "  +============================================+" -ForegroundColor $color
Write-Host "  |  Sync complete: $successCount ok, $failCount issues              |" -ForegroundColor $color
Write-Host "  +============================================+" -ForegroundColor $color
Write-Host ""
