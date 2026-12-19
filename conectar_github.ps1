# Crea el repo PRIVADO rush-brain en tu GitHub y sube el Cerebro.
# Requisito (una sola vez, en tu PowerShell): gh auth login
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
gh auth status
if ($LASTEXITCODE -ne 0) { Write-Host "Primero ejecuta: gh auth login" -ForegroundColor Yellow; exit 1 }
$remote = git remote
if ($remote) {
    git push -u origin HEAD
} else {
    gh repo create rush-brain --private --source . --remote origin --push
}
Write-Host "Cerebro subido a GitHub (privado)." -ForegroundColor Green
