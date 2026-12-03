# Installs the Solarized Osaka (Night) theme into VS Code.
# Symlinks this folder into %USERPROFILE%\.vscode\extensions so a `git pull`
# on your dotfiles is enough to update it. Falls back to a copy if you lack
# symlink permission (enable Windows Developer Mode to get symlinks without admin).
#
# Usage:  powershell -ExecutionPolicy Bypass -File .\install.ps1
$ErrorActionPreference = 'Stop'

$src  = $PSScriptRoot
$dest = Join-Path $env:USERPROFILE '.vscode\extensions\solarized-osaka-night'

if (Test-Path $dest) {
    Remove-Item $dest -Recurse -Force
}

try {
    New-Item -ItemType SymbolicLink -Path $dest -Target $src -ErrorAction Stop | Out-Null
    Write-Host "Symlinked: $dest -> $src" -ForegroundColor Green
}
catch {
    Copy-Item $src $dest -Recurse -Force
    Write-Host "Copied (symlink not permitted): $src -> $dest" -ForegroundColor Yellow
    Write-Host "Re-run this script after pulling dotfiles updates." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Done. Now in VS Code:" -ForegroundColor Cyan
Write-Host "  1. Reload the window (Ctrl+Shift+P -> 'Developer: Reload Window')"
Write-Host "  2. Ctrl+K Ctrl+T  ->  pick 'Solarized Osaka (Night)'"
