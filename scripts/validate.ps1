param(
    [switch]$WriteManifest
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$failures = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]

function Add-Failure([string]$message) { $script:failures.Add($message) }
function Add-Warning([string]$message) { $script:warnings.Add($message) }

function Read-Text([string]$relativePath) {
    $path = Join-Path $root $relativePath
    if (Test-Path $path) { return (Get-Content $path -Raw) }
    return ""
}

# Runtime files copied into a project. Keep this list in sync with SKILL.md.
$runtimeRoots = @(
    "AGENTS.md", "SKILL.md", "INDEX.md", "LICENSE", "CHANGELOG.md", "VERSION",
    "reference", "templates", "commands", "examples"
)

$runtime = @()
foreach ($item in $runtimeRoots) {
    $path = Join-Path $root $item
    if (Test-Path $path -PathType Container) {
        $runtime += Get-ChildItem $path -Recurse -File
    } elseif (Test-Path $path) {
        $runtime += Get-Item $path
    }
}

# 1. Version sync.
$version = (Read-Text "VERSION").Trim()
$skillText = Read-Text "SKILL.md"
$agentsText = Read-Text "AGENTS.md"
$readmeText = Read-Text "README.md"
$changelogText = Read-Text "CHANGELOG.md"

$skillVersion = if ($skillText -match "(?m)^version:\s*(\S+)") { $Matches[1] } else { "" }
$agentsVersion = if ($agentsText -match "\*\*Version:\*\*\s*(\S+)") { $Matches[1] } else { "" }
$readmeVersion = if ($readmeText -match "\(v([0-9]+\.[0-9]+\.[0-9]+)\)") { $Matches[1] } else { "" }
$changelogVersion = if ($changelogText -match "## \[([0-9]+\.[0-9]+\.[0-9]+)\]") { $Matches[1] } else { "" }

foreach ($pair in @(
    @("VERSION", $version),
    @("SKILL.md", $skillVersion),
    @("AGENTS.md", $agentsVersion),
    @("README.md", $readmeVersion),
    @("CHANGELOG.md", $changelogVersion)
)) {
    if ($pair[1] -ne $version) {
        Add-Failure "Version mismatch: $($pair[0]) says '$($pair[1])', VERSION says '$version'."
    }
}

# 2. Status vocabulary and dead references in runtime docs.
$deadPatterns = @(
    "\[/\]",
    "enroll\.ps1",
    "sync\.ps1",
    "audit\.ps1",
    "status\.ps1",
    "unenroll\.ps1",
    "plan-index\.md",
    "plan-phase\.md",
    "phase-01"
)

foreach ($file in $runtime) {
    if ($file.Extension -ne ".md") { continue }
    # CHANGELOG.md is a historical record; it may name removed files.
    if ($file.Name -eq "CHANGELOG.md") { continue }
    $text = Get-Content $file.FullName -Raw
    foreach ($pattern in $deadPatterns) {
        if ($text -match $pattern) {
            Add-Failure "$($file.FullName.Substring($root.Length + 1)) contains dead reference pattern '$pattern'."
        }
    }
}

# 3. Absolute paths in runtime docs.
foreach ($file in $runtime) {
    if ($file.Extension -ne ".md") { continue }
    $text = Get-Content $file.FullName -Raw
    if ($text -match '(?i)(file:///|[A-Za-z]:\\|/Users/|/home/)') {
        Add-Failure "$($file.FullName.Substring($root.Length + 1)) contains an absolute path (drive letter, home directory, or file URI)."
    }
}

# 4. Binding markers.
$projectTemplate = Read-Text "templates/project-agentsmd-template.md"
$globalTemplate = Read-Text "templates/global-agentsmd-template.md"
$agentsTextForMarkers = Read-Text "AGENTS.md"

function Count-Text([string]$text, [string]$needle) {
    return ([regex]::Matches($text, [regex]::Escape($needle))).Count
}

if ((Count-Text $projectTemplate "BEGIN: agents-work-protocol:brain v2") -ne 1) {
    Add-Failure "Project template must contain exactly one ':brain v2' BEGIN marker."
}
if ((Count-Text $projectTemplate "END: agents-work-protocol:brain v2") -ne 1) {
    Add-Failure "Project template must contain exactly one ':brain v2' END marker."
}
if ((Count-Text $globalTemplate "BEGIN: agents-work-protocol:global v2") -ne 1) {
    Add-Failure "Global template must contain exactly one ':global v2' BEGIN marker."
}
if ((Count-Text $globalTemplate "END: agents-work-protocol:global v2") -ne 1) {
    Add-Failure "Global template must contain exactly one ':global v2' END marker."
}
if ((Count-Text $agentsTextForMarkers "BEGIN: agents-work-protocol:brain v2") -ne 1) {
    Add-Failure "AGENTS.md must contain exactly one ':brain v2' BEGIN marker."
}
if ((Count-Text $agentsTextForMarkers "END: agents-work-protocol:brain v2") -ne 1) {
    Add-Failure "AGENTS.md must contain exactly one ':brain v2' END marker."
}

# 5. Index and command coverage.
$indexText = Read-Text "INDEX.md"
foreach ($required in @(
    "templates/plan.md", "templates/track.md", "commands/INDEX.md",
    "examples/INDEX.md", "docs/Skills_Audit.md"
)) {
    if ($indexText -notmatch [regex]::Escape($required)) {
        Add-Failure "INDEX.md does not mention '$required'."
    }
}

$commandIndex = Read-Text "commands/INDEX.md"
foreach ($file in Get-ChildItem (Join-Path $root "commands") -Filter "*.md" -File) {
    if ($file.BaseName -eq "INDEX") { continue }
    if ($file.BaseName -notmatch "^agentswork_") {
        Add-Failure "Command spec '$($file.Name)' must use the 'agentswork_' prefix."
    }
    $command = "/" + $file.BaseName
    if ($commandIndex -notmatch [regex]::Escape($command)) {
        Add-Failure "commands/INDEX.md does not list '$command'."
    }
}

# 6. Line caps.
$agentsLines = (Get-Content (Join-Path $root "AGENTS.md")).Count
$skillLines = (Get-Content (Join-Path $root "SKILL.md")).Count
$projectTemplateLines = (Get-Content (Join-Path $root "templates/project-agentsmd-template.md")).Count
if ($agentsLines -gt 140) { Add-Failure "AGENTS.md is $agentsLines lines; cap is 140." }
if ($skillLines -gt 150) { Add-Failure "SKILL.md is $skillLines lines; cap is 150." }
if ($projectTemplateLines -gt 150) { Add-Failure "project-agentsmd-template.md is $projectTemplateLines lines; cap is 150." }

# 7. Local markdown links in key docs.
$linkFiles = @("README.md", "docs/ONBOARDING.md", "docs/Skills_Audit.md", "commands/INDEX.md", "examples/INDEX.md")
foreach ($relative in $linkFiles) {
    $filePath = Join-Path $root $relative
    if (-not (Test-Path $filePath)) { continue }
    $text = Get-Content $filePath -Raw
    $matches = [regex]::Matches($text, "\]\(([^)]+)\)")
    foreach ($match in $matches) {
        $target = $match.Groups[1].Value.Trim()
        if ($target -match "^(https?://|#|mailto:)" ) { continue }
        if ($target -match "[<>{}*]") { continue }
        $target = $target.Split("#")[0]
        if ([string]::IsNullOrWhiteSpace($target)) { continue }
        $resolved = Join-Path (Split-Path $filePath -Parent) $target
        if (-not (Test-Path $resolved)) {
            Add-Warning "$relative links to missing local path '$target'."
        }
    }
}

# 8. Plan files.
$plansDir = Join-Path $root "plans"
if (Test-Path $plansDir) {
    foreach ($folder in Get-ChildItem $plansDir -Directory) {
        if ($folder.Name -eq "archive") { continue }
        $planFile = Join-Path $folder.FullName "PLAN.md"
        if (-not (Test-Path $planFile)) {
            Add-Failure "Plan folder '$($folder.Name)' has no PLAN.md."
            continue
        }
        $planText = Get-Content $planFile -Raw
        foreach ($section in @("**Status:**", "**Approved by user:**", "## Context Proof", "## Impact Map")) {
            if ($planText -notmatch [regex]::Escape($section)) {
                Add-Warning "Plan '$($folder.Name)' is missing section '$section'."
            }
        }
    }
}

# 9. High-confidence secret scan of the working tree.
$secretPatterns = @(
    "-----BEGIN (RSA |OPENSSH |EC |DSA |PGP )?PRIVATE KEY-----",
    "AKIA[0-9A-Z]{16}",
    "gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}",
    "xox[baprs]-[A-Za-z0-9-]{10,}",
    "AIza[0-9A-Za-z\-_]{35}",
    "[sr]k_live_[0-9a-zA-Z]{20,}",
    "sk-[A-Za-z0-9]{20,}",
    "eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}",
    "(?i)(mongodb(\+srv)?|postgres(ql)?|mysql|redis|amqp|smtp)://[^\s'`"]+"
)
$scanFiles = Get-ChildItem $root -Recurse -File | Where-Object {
    $_.FullName -notmatch "\\.git\\" -and $_.Length -lt 2MB
}
foreach ($file in $scanFiles) {
    $text = Get-Content $file.FullName -Raw -ErrorAction SilentlyContinue
    if ($null -eq $text) { continue }
    foreach ($pattern in $secretPatterns) {
        if ($text -match $pattern) {
            Add-Failure "Possible secret detected in '$($file.FullName.Substring($root.Length + 1))' (pattern: $pattern)."
        }
    }
}

# 10. Manifest.
$manifestPath = Join-Path $root "MANIFEST.sha256"
$manifestLines = @()
foreach ($file in ($runtime | Sort-Object FullName)) {
    $relative = $file.FullName.Substring($root.Length + 1).Replace("\", "/")
    $hash = (Get-FileHash $file.FullName -Algorithm SHA256).Hash.ToLower()
    $manifestLines += "$hash  $relative"
}

if ($WriteManifest) {
    [System.IO.File]::WriteAllText($manifestPath, (($manifestLines -join "`n") + "`n"), [System.Text.Encoding]::ASCII)
    Write-Host "Wrote MANIFEST.sha256 with $($manifestLines.Count) files." -ForegroundColor Cyan
} elseif (Test-Path $manifestPath) {
    $expected = Get-Content $manifestPath
    foreach ($line in $expected) {
        if ($line -notmatch "^([a-f0-9]{64})  (.+)$") { continue }
        $expectedHash = $Matches[1]
        $relative = $Matches[2]
        $actualPath = Join-Path $root $relative.Replace("/", "\")
        if (-not (Test-Path $actualPath)) {
            Add-Failure "MANIFEST.sha256 lists missing file '$relative'."
            continue
        }
        $actualHash = (Get-FileHash $actualPath -Algorithm SHA256).Hash.ToLower()
        if ($actualHash -ne $expectedHash) {
            Add-Failure "Manifest hash mismatch for '$relative'."
        }
    }
} else {
    Add-Warning "MANIFEST.sha256 is missing. Run with -WriteManifest."
}

# Report.
foreach ($warning in $warnings) { Write-Host "WARN  $warning" -ForegroundColor Yellow }
foreach ($failure in $failures) { Write-Host "FAIL  $failure" -ForegroundColor Red }

if ($failures.Count -gt 0) {
    Write-Host "`n$($failures.Count) failure(s), $($warnings.Count) warning(s)." -ForegroundColor Red
    exit 1
}

Write-Host "OK  $($runtime.Count) runtime files checked; 0 failures, $($warnings.Count) warning(s)." -ForegroundColor Green
exit 0
