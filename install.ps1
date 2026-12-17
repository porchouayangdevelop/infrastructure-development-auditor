param(
    [switch]$Global,
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$SkillName = "infrastructure-development-auditor"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$Source = Join-Path $RepoRoot ".agent/skills/$SkillName"

if (-not (Test-Path (Join-Path $Source "SKILL.md"))) {
    throw "Cannot find bundled SKILL.md. Run this script from the cloned repository."
}

if ($Global) {
    $Base = Join-Path $HOME ".gemini/antigravity/skills"
} else {
    $Base = Join-Path (Get-Location) ".agent/skills"
}

$Target = Join-Path $Base $SkillName
New-Item -ItemType Directory -Force -Path $Base | Out-Null

if (Test-Path $Target) {
    if (-not $Force) {
        throw "Already exists: $Target. Use -Force to replace it (a backup will be created)."
    }
    $Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $Backup = "$Target.backup-$Stamp"
    Move-Item $Target $Backup
    Write-Host "Backup created: $Backup"
}

Copy-Item -Recurse $Source $Target
Write-Host "Installed $SkillName to: $Target"
Write-Host "Next: open the project in Antigravity and ask Gemini:"
Write-Host "Use the infrastructure-development-auditor skill. ##initialize"
