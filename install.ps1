# Installs the Roblox Creative Task Orchestrator skill.
# Usage: .\install.ps1                 (Claude Code)
#      .\install.ps1 -Target codex   (Codex)
#      .\install.ps1 -Target all     (both)
param(
    [ValidateSet('claude', 'codex', 'all')]
    [string]$Target = 'claude'
)
$ErrorActionPreference = 'Stop'
$name = 'roblox-creative-task-orchestrator'
$source = Join-Path $PSScriptRoot $name
if (-not (Test-Path (Join-Path $source 'SKILL.md'))) {
    throw "Cannot find $source\SKILL.md. Run the script from the repository root."
}
$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
$roots = @()
if ($Target -in 'claude', 'all') { $roots += (Join-Path $HOME '.claude\skills') }
if ($Target -in 'codex', 'all') { $roots += (Join-Path $codexHome 'skills') }
foreach ($root in $roots) {
    $dest = Join-Path $root $name
    New-Item -ItemType Directory -Force -Path $root | Out-Null
    if (Test-Path $dest) {
        $backupRoot = Join-Path (Split-Path $root -Parent) 'skills-backup'
        New-Item -ItemType Directory -Force -Path $backupRoot | Out-Null
        $backup = Join-Path $backupRoot "$name-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
        Move-Item $dest $backup
        Write-Host "Previous version backed up to $backup"
    }
    Copy-Item -Recurse $source $dest
    Write-Host "Installed to $dest"
}
Write-Host 'Done. Restart the agent or open a new session.'
