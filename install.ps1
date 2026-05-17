#!/usr/bin/env pwsh
# Claude Code statusline installer — Windows (PowerShell 7+)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ClaudeDir  = Join-Path $env:USERPROFILE '.claude'
$ScriptDest = Join-Path $ClaudeDir 'statusline-command.ps1'
$Settings   = Join-Path $ClaudeDir 'settings.json'

# 1. Copy the script
if (-not (Test-Path $ClaudeDir)) { New-Item -ItemType Directory -Path $ClaudeDir | Out-Null }
Copy-Item (Join-Path $PSScriptRoot 'statusline-command.ps1') $ScriptDest -Force
Write-Host "✓ Installed $ScriptDest"

# 2. Create settings.json if missing
if (-not (Test-Path $Settings)) { '{}' | Set-Content $Settings -Encoding UTF8 }

# 3. Merge statusLine key (non-destructive — existing keys untouched)
$cfg = Get-Content $Settings -Raw | ConvertFrom-Json

$statusLine = [pscustomobject]@{
    type    = 'command'
    command = "powershell -ExecutionPolicy Bypass -File `"$env:USERPROFILE\.claude\statusline-command.ps1`""
}

if (-not ($cfg.PSObject.Properties.Name -contains 'statusLine')) {
    $cfg | Add-Member -NotePropertyName 'statusLine' -NotePropertyValue $statusLine
} else {
    $cfg.statusLine = $statusLine
}

$cfg | ConvertTo-Json -Depth 10 | Set-Content $Settings -Encoding UTF8
Write-Host "✓ Updated $Settings"
Write-Host ""
Write-Host "Done. Restart Claude Code to see the statusline."
