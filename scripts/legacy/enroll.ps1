<#
.SYNOPSIS
    Enroll a project into the centralized agents-work skill system.

.DESCRIPTION
    Creates a symlink (or copy) in the target project's .agents/skills/ directory
    pointing back to the central skill source. Updates the project registry.

.PARAMETER ProjectPath
    Absolute path to the project root directory.

.PARAMETER ProjectId
    A short, human-readable identifier for the project (e.g., "myapp-flutter").
    Defaults to the folder name of ProjectPath.

.PARAMETER Agents
    Comma-separated list of agent hosts this project uses.
    Example: "claude-code,opencode,gemini-cli"
    Defaults to "all".

.PARAMETER UseCopy
    If set, copies files instead of creating a symlink. Use for tools that
    don't follow symlinks. You'll need to run sync.ps1 after skill updates.

.EXAMPLE
    .\enroll.ps1 -ProjectPath "D:\Projects\myapp" -ProjectId "myapp"
    .\enroll.ps1 -ProjectPath "D:\Projects\myapp" -Agents "claude-code,opencode"
    .\enroll.ps1 -ProjectPath "D:\Projects\myapp" -UseCopy
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectPath,

    [string]$ProjectId,

    [string]$Agents = "all",

    [switch]$UseCopy
)

# -- Setup -----------------------------------------------------------------

$ErrorActionPreference = "Stop"
$SkillRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$RegistryPath = Join-Path $SkillRoot "projects\registry.json"
$SkillName = "agents_work_protocol_skill"
. (Join-Path $PSScriptRoot "lib.ps1")

# Resolve the project path
$ProjectPath = (Resolve-Path $ProjectPath -ErrorAction Stop).Path

# Default ProjectId to the folder name
if (-not $ProjectId) {
    $ProjectId = Split-Path -Leaf $ProjectPath
}

Write-Host ""
Write-Host "+=========================================================+" -ForegroundColor Cyan
Write-Host "|          Agents Work - Project Enrollment                |" -ForegroundColor Cyan
Write-Host "+=========================================================+" -ForegroundColor Cyan
Write-Host ""

# -- Validate --------------------------------------------------------------

if (-not (Test-Path $ProjectPath -PathType Container)) {
    Write-Host "  [X] Project path does not exist: $ProjectPath" -ForegroundColor Red
    exit 1
}

Write-Host "  Project:  $ProjectId" -ForegroundColor White
Write-Host "  Path:     $ProjectPath" -ForegroundColor Gray
Write-Host "  Agents:   $Agents" -ForegroundColor Gray
Write-Host "  Method:   $(if ($UseCopy) { 'Copy' } else { 'Symlink' })" -ForegroundColor Gray
Write-Host ""

# -- Create .agents/skills/ in the project ---------------------------------

$TargetSkillsDir = Join-Path $ProjectPath ".agents\skills"
$TargetSkillPath = Join-Path $TargetSkillsDir $SkillName

# Check if already enrolled
if (Test-Path $TargetSkillPath) {
    $item = Get-Item $TargetSkillPath -Force
    if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
        Write-Host "  [i] Symlink already exists at:" -ForegroundColor Yellow
        Write-Host "      $TargetSkillPath" -ForegroundColor Gray
        Write-Host "  Updating registry entry only." -ForegroundColor Yellow
    } else {
        Write-Host "  [i] Skill folder already exists (as copy) at:" -ForegroundColor Yellow
        Write-Host "      $TargetSkillPath" -ForegroundColor Gray
        Write-Host "  Updating registry entry only." -ForegroundColor Yellow
    }
} else {
    # Ensure parent directory exists
    if (-not (Test-Path $TargetSkillsDir)) {
        New-Item -ItemType Directory -Path $TargetSkillsDir -Force | Out-Null
        Write-Host "  [OK] Created .agents/skills/ directory" -ForegroundColor Green
    }

    if ($UseCopy) {
        # Copy the skill files (excluding .git, projects, scripts)
        $excludeDirs = @(".git", "projects", "scripts")
        
        New-Item -ItemType Directory -Path $TargetSkillPath -Force | Out-Null
        
        Get-ChildItem -Path $SkillRoot -Force | Where-Object {
            $_.Name -notin $excludeDirs
        } | ForEach-Object {
            if ($_.PSIsContainer) {
                Copy-Item -Path $_.FullName -Destination (Join-Path $TargetSkillPath $_.Name) -Recurse -Force
            } else {
                Copy-Item -Path $_.FullName -Destination (Join-Path $TargetSkillPath $_.Name) -Force
            }
        }
        
        Write-Host "  [OK] Copied skill files to project" -ForegroundColor Green
        Write-Host "       Run sync.ps1 after updating the skill to keep copies current." -ForegroundColor Gray
    } else {
        # Create symlink (requires admin on Windows, or Developer Mode)
        try {
            New-Item -ItemType SymbolicLink -Path $TargetSkillPath -Target $SkillRoot -Force | Out-Null
            Write-Host "  [OK] Created symlink:" -ForegroundColor Green
            Write-Host "       $TargetSkillPath" -ForegroundColor Gray
            Write-Host "       -> $SkillRoot" -ForegroundColor Gray
        } catch {
            Write-Host "  [X] Failed to create symlink. Try one of:" -ForegroundColor Red
            Write-Host "      1. Run PowerShell as Administrator" -ForegroundColor Yellow
            Write-Host "      2. Enable Developer Mode (Settings > For Developers > Developer Mode)" -ForegroundColor Yellow
            Write-Host "      3. Use -UseCopy flag for file copy instead" -ForegroundColor Yellow
            Write-Host ""
            Write-Host "  Error: $_" -ForegroundColor DarkRed
            exit 1
        }
    }
}

# -- Also add .agents/skills to .gitignore if git project ------------------

$GitignorePath = Join-Path $ProjectPath ".gitignore"
$IgnoreEntry = ".agents/skills/"

if (Test-Path (Join-Path $ProjectPath ".git")) {
    if (Test-Path $GitignorePath) {
        $content = Get-Content $GitignorePath -Raw -ErrorAction SilentlyContinue
        if ($content -and ($content -notmatch [regex]::Escape($IgnoreEntry))) {
            Add-Content -Path $GitignorePath -Value "`n# Centralized agent skills (symlinked)`n$IgnoreEntry"
            Write-Host "  [OK] Added $IgnoreEntry to .gitignore" -ForegroundColor Green
        }
    } else {
        Set-Content -Path $GitignorePath -Value "# Centralized agent skills (symlinked)`n$IgnoreEntry"
        Write-Host "  [OK] Created .gitignore with $IgnoreEntry" -ForegroundColor Green
    }
}

# -- Inject / refresh the central brain binding ---------------------------

$AgentsPath = Get-ProjectAgentsPath -ProjectPath $ProjectPath
$bindingResult = Set-BindingBlock -AgentsPath $AgentsPath -CreateIfMissing -ProjectId $ProjectId

switch ($bindingResult) {
    "created" {
        Write-Host "  [OK] Created AGENTS.md with brain binding v2" -ForegroundColor Green
    }
    "injected" {
        Write-Host "  [OK] Injected brain binding v2 into AGENTS.md" -ForegroundColor Green
    }
    "updated" {
        Write-Host "  [OK] Refreshed brain binding v2 in AGENTS.md" -ForegroundColor Green
    }
    "unchanged" {
        Write-Host "  [i] Brain binding v2 already current" -ForegroundColor Gray
    }
    "duplicate" {
        Write-Host "  [!] Multiple brain binding blocks found - resolve manually" -ForegroundColor Yellow
    }
    "missing-file" {
        Write-Host "  [!] AGENTS.md missing - binding not injected" -ForegroundColor Yellow
    }
}

$brokenLinks = @(Get-BrokenLinks -ProjectPath $ProjectPath)
if ($brokenLinks.Count -eq 0) {
    Write-Host "  [OK] No broken links detected in AGENTS.md" -ForegroundColor Green
} else {
    Write-Host "  [!] $($brokenLinks.Count) broken link(s) detected in AGENTS.md:" -ForegroundColor Yellow
    foreach ($broken in $brokenLinks) {
        Write-Host "      $($broken.Target) -> $($broken.Resolved)" -ForegroundColor DarkYellow
        Write-Host "      Fix the link or remove the stale reference." -ForegroundColor Gray
    }
}

# -- Update Registry -------------------------------------------------------

$registry = Get-Content $RegistryPath -Raw | ConvertFrom-Json

# Check if project already exists in registry
$existingIndex = -1
for ($i = 0; $i -lt $registry.projects.Count; $i++) {
    if ($registry.projects[$i].id -eq $ProjectId) {
        $existingIndex = $i
        break
    }
}

$enrolledAt = if ($existingIndex -ge 0) {
    $registry.projects[$existingIndex].enrolled_at
} else {
    (Get-Date -Format "yyyy-MM-dd")
}

$entry = [PSCustomObject]@{
    id          = $ProjectId
    path        = $ProjectPath
    agents      = ($Agents -split ",") | ForEach-Object { $_.Trim() }
    method      = if ($UseCopy) { "copy" } else { "symlink" }
    enrolled_at = $enrolledAt
    active      = $true
}

if ($existingIndex -ge 0) {
    $registry.projects[$existingIndex] = $entry
    Write-Host "  [OK] Updated existing registry entry" -ForegroundColor Green
} else {
    $registry.projects += $entry
    Write-Host "  [OK] Added to project registry" -ForegroundColor Green
}

$registry | ConvertTo-Json -Depth 10 | Set-Content $RegistryPath -Encoding UTF8
Write-Host ""

# -- Create project-specific config (if not exists) ------------------------

$ProjectConfigDir = Join-Path $SkillRoot "projects\$ProjectId"
$ProjectConfigPath = Join-Path $ProjectConfigDir "config.json"

if (-not (Test-Path $ProjectConfigPath)) {
    New-Item -ItemType Directory -Path $ProjectConfigDir -Force | Out-Null
    
    $projectConfig = [PSCustomObject]@{
        project_id    = $ProjectId
        project_path  = $ProjectPath
        notes         = "Add project-specific skill overrides here"
        custom_rules  = @()
        brain_version = "v2"
        last_sync     = (Get-Date -Format "yyyy-MM-dd")
    }
    
    $projectConfig | ConvertTo-Json -Depth 5 | Set-Content $ProjectConfigPath -Encoding UTF8
    Write-Host "  [OK] Created project config at:" -ForegroundColor Green
    Write-Host "       projects\$ProjectId\config.json" -ForegroundColor Gray
}

# -- Summary ---------------------------------------------------------------

Write-Host ""
Write-Host "  +============================================+" -ForegroundColor Green
Write-Host "  |  [OK] Project '$ProjectId' enrolled!       |" -ForegroundColor Green
Write-Host "  +============================================+" -ForegroundColor Green
Write-Host ""
Write-Host "  Any AI agent opening $ProjectPath" -ForegroundColor White
Write-Host "  will auto-discover the skill via .agents/skills/" -ForegroundColor White
Write-Host "  and read the brain binding at the top of AGENTS.md." -ForegroundColor White
Write-Host ""
