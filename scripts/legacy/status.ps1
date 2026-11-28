<#
.SYNOPSIS
    Show the status of all enrolled projects.

.DESCRIPTION
    Reads the project registry and checks the health of each enrollment -
    whether symlinks are intact, copies are up-to-date, and project paths exist.

.EXAMPLE
    .\status.ps1
#>

# -- Setup -----------------------------------------------------------------

$ErrorActionPreference = "Stop"
$SkillRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$RegistryPath = Join-Path $SkillRoot "projects\registry.json"
$SkillName = "agents_work_protocol_skill"
. (Join-Path $PSScriptRoot "lib.ps1")

Write-Host ""
Write-Host "+=========================================================+" -ForegroundColor Cyan
Write-Host "|          Agents Work - Enrollment Status                 |" -ForegroundColor Cyan
Write-Host "+=========================================================+" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Skill source: $SkillRoot" -ForegroundColor Gray
Write-Host ""

# -- Load registry ---------------------------------------------------------

$registry = Get-Content $RegistryPath -Raw | ConvertFrom-Json

if ($registry.projects.Count -eq 0) {
    Write-Host "  [i] No projects enrolled yet." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  To enroll a project:" -ForegroundColor White
    Write-Host "    .\enroll.ps1 -ProjectPath `"D:\Projects\your-project`"" -ForegroundColor Gray
    Write-Host ""
    exit 0
}

# -- Check each project ----------------------------------------------------

$activeCount = 0
$inactiveCount = 0
$healthyCount = 0
$brokenCount = 0

foreach ($project in $registry.projects) {
    $status = if ($project.active) { "ACTIVE" } else { "INACTIVE" }
    $statusColor = if ($project.active) { "Green" } else { "DarkGray" }
    $activeCount += [int]$project.active
    $inactiveCount += [int](-not $project.active)
    
    Write-Host "  +-- $($project.id) [$status]" -ForegroundColor $statusColor
    Write-Host "  |   Path:     $($project.path)" -ForegroundColor Gray
    Write-Host "  |   Agents:   $($project.agents -join ', ')" -ForegroundColor Gray
    Write-Host "  |   Method:   $($project.method)" -ForegroundColor Gray
    Write-Host "  |   Enrolled: $($project.enrolled_at)" -ForegroundColor Gray
    
    if ($project.active) {
        # Check if project path exists
        if (-not (Test-Path $project.path)) {
            Write-Host "  |   Health:   [X] Project path missing!" -ForegroundColor Red
            $brokenCount++
        } else {
            $TargetSkillPath = Join-Path $project.path ".agents\skills\$SkillName"
            
            if (-not (Test-Path $TargetSkillPath)) {
                Write-Host "  |   Health:   [X] Skill not found in project!" -ForegroundColor Red
                Write-Host "  |             Run sync.ps1 -Force to fix" -ForegroundColor Yellow
                $brokenCount++
            } else {
                $item = Get-Item $TargetSkillPath -Force
                if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
                    $linkTarget = $item.Target
                    if ($linkTarget -eq $SkillRoot -or $linkTarget -contains $SkillRoot) {
                        Write-Host "  |   Health:   [OK] Symlink intact -> source" -ForegroundColor Green
                        $healthyCount++
                    } else {
                        Write-Host "  |   Health:   [!] Symlink points to wrong target" -ForegroundColor Yellow
                        $brokenCount++
                    }
                } else {
                    Write-Host "  |   Health:   [OK] Copy present (may need sync)" -ForegroundColor Yellow
                    $healthyCount++
                }
            }

            $AgentsPath = Get-ProjectAgentsPath -ProjectPath $project.path
            $binding = Get-BindingStatus -AgentsPath $AgentsPath
            $bindingColor = switch ($binding) {
                "ok" { "Green" }
                "missing" { "Red" }
                "missing-file" { "Red" }
                default { "Yellow" }
            }
            Write-Host "  |   Binding:  [$binding]" -ForegroundColor $bindingColor
            if ($binding -ne "ok") { $brokenCount++ }

            $brokenLinks = @(Get-BrokenLinks -ProjectPath $project.path)
            if ($brokenLinks.Count -eq 0) {
                Write-Host "  |   Links:    [OK] no broken links" -ForegroundColor Green
            } else {
                Write-Host "  |   Links:    [!] $($brokenLinks.Count) broken link(s)" -ForegroundColor Yellow
                $brokenCount++
            }
        }
    }
    
    Write-Host "  +--" -ForegroundColor $statusColor
    Write-Host ""
}

# -- Summary ---------------------------------------------------------------

$color = if ($brokenCount -eq 0) { "Green" } else { "Yellow" }
Write-Host "  -------------------------------------------------" -ForegroundColor Gray
Write-Host "  Total: $($registry.projects.Count) | Active: $activeCount | Inactive: $inactiveCount | Healthy: $healthyCount | Issues: $brokenCount" -ForegroundColor White
Write-Host ""
