# Instala la memoria global para Claude Code y Codex CLI (Windows).
# No borra nada: añade una referencia una sola vez y guarda copia .bak.
$ErrorActionPreference = "Stop"

$MemoryDir = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$AgentsFile = (Join-Path $MemoryDir "AGENTS.md") -replace '\\', '/'

function Add-LineOnce([string]$Target, [string]$Line) {
    $dir = Split-Path $Target -Parent
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    if (Test-Path $Target) {
        if ((Get-Content $Target) -contains $Line) { Write-Host "Ya configurado: $Target"; return }
        Copy-Item $Target "$Target.bak" -Force
        Add-Content -Path $Target -Value "" -Encoding utf8
    }
    Add-Content -Path $Target -Value @("# Memoria global de Mario (ai-memory)", $Line) -Encoding utf8
    Write-Host "Añadido a: $Target"
}

Add-LineOnce (Join-Path $HOME ".claude/CLAUDE.md") "@$AgentsFile"
Add-LineOnce (Join-Path $HOME ".codex/AGENTS.md") "Lee y sigue siempre la memoria en: $AgentsFile (y los archivos que enlaza)."

Write-Host ""
Write-Host "Listo. Para Cursor y ChatGPT pega templates/user-rules-short.md en sus ajustes (ver README)."
