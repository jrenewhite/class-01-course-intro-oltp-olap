$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$DemoDir = Split-Path -Parent $ScriptDir

& (Join-Path $ScriptDir "check-prereqs.ps1")
if ($LASTEXITCODE -ne 0) {
  exit $LASTEXITCODE
}

docker compose -f (Join-Path $DemoDir "docker-compose.yml") up -d --build

Write-Host ""
Write-Host "Ambiente listo."
Write-Host ""
Write-Host "Acceso por psql:"
Write-Host "  psql postgresql://developer:developer@localhost:5432/advanced_databases"
Write-Host ""
Write-Host "Acceso por SSH:"
Write-Host "  ssh developer@localhost -p 2222"
Write-Host "  password: developer"
Write-Host ""
Write-Host "Siguiente lectura:"
Write-Host "  demo/walkthrough.md"
