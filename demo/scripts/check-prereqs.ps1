$ErrorActionPreference = "Stop"
$status = 0

function Write-CheckResult {
  param(
    [string]$State,
    [string]$Message
  )

  Write-Host "[$State] $Message"
}

function Test-Binary {
  param(
    [string]$Label,
    [string]$CommandName
  )

  if (Get-Command $CommandName -ErrorAction SilentlyContinue) {
    Write-CheckResult "OK" "$Label disponible"
    return $true
  }

  Write-CheckResult "MISSING" "$Label no esta instalado o no esta en PATH"
  $script:status = 1
  return $false
}

function Test-DockerCompose {
  try {
    docker compose version | Out-Null
    Write-CheckResult "OK" "docker compose disponible"
  }
  catch {
    Write-CheckResult "MISSING" "docker compose no esta disponible"
    $script:status = 1
  }
}

function Test-DockerDaemon {
  try {
    docker info | Out-Null
    Write-CheckResult "OK" "Docker daemon en ejecucion"
  }
  catch {
    Write-CheckResult "NOT RUNNING" "Docker daemon no esta corriendo"
    $script:status = 1
  }
}

$hasDocker = Test-Binary -Label "docker" -CommandName "docker"

if ($hasDocker) {
  Test-DockerCompose
  Test-DockerDaemon
}

if ($status -ne 0) {
  Write-Host ""
  Write-Host "Correccion minima sugerida:"
  Write-Host "- instala Docker Desktop"
  Write-Host "- verifica que docker compose este disponible"
  Write-Host "- inicia Docker antes de ejecutar start-session"
}

exit $status
