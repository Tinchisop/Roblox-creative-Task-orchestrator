# Instala la skill Roblox Creative Task Orchestrator.
# Uso: .\install.ps1                 (Claude Code)
#      .\install.ps1 -Target codex   (Codex)
#      .\install.ps1 -Target all     (los dos)
param(
    [ValidateSet('claude', 'codex', 'all')]
    [string]$Target = 'claude'
)
$ErrorActionPreference = 'Stop'
$name = 'roblox-creative-task-orchestrator'
$source = Join-Path $PSScriptRoot $name
if (-not (Test-Path (Join-Path $source 'SKILL.md'))) {
    throw "No encuentro $source\SKILL.md. Ejecuta el script desde la raiz del repositorio."
}
$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
$roots = @()
if ($Target -in 'claude', 'all') { $roots += (Join-Path $HOME '.claude\skills') }
if ($Target -in 'codex', 'all') { $roots += (Join-Path $codexHome 'skills') }
foreach ($root in $roots) {
    $dest = Join-Path $root $name
    New-Item -ItemType Directory -Force -Path $root | Out-Null
    if (Test-Path $dest) {
        $backup = "$dest.bak-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
        Move-Item $dest $backup
        Write-Host "Version anterior guardada en $backup"
    }
    Copy-Item -Recurse $source $dest
    Write-Host "Instalada en $dest"
}
Write-Host 'Listo. Reinicia el agente o abre una sesion nueva.'
