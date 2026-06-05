Param(
  [Parameter(Position = 0)]
  [string]$ActivityName
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Resolve-Path (Join-Path $ScriptDir '..')
$ComposeFile = Join-Path $RepoRoot 'demo/docker-compose.yml'
$WorkspaceRepoRoot = '/workspace/session'
$DatabaseUrl = if ($env:DATABASE_URL) {
  $env:DATABASE_URL
} else {
  'postgresql://developer:developer@postgres:5432/advanced_databases'
}

function Invoke-Compose {
  param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Args
  )

  & docker compose -f $ComposeFile @Args
  if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
  }
}

function Show-Usage {
  Write-Host "Uso: .\scripts\run-activity.ps1 <activity-name>" -ForegroundColor Red
  exit 1
}

if (-not $ActivityName) {
  Show-Usage
}

$ActivityDir = Join-Path $RepoRoot "activities/$ActivityName"
$SubmissionSql = Join-Path $ActivityDir 'submission.sql'
$PublicTestsDir = Join-Path $ActivityDir 'tests/public'
$PrivateTestsDir = Join-Path $ActivityDir 'tests/private'
$ActualDir = Join-Path $ActivityDir 'actual'
$ActualCsv = Join-Path $ActualDir 'output.csv'
$PublicExpectedCsv = Join-Path $PublicTestsDir 'expected.csv'
$PrivateExpectedCsv = Join-Path $PrivateTestsDir 'expected.csv'
$InputSql = Join-Path $PublicTestsDir 'input.sql'
$TestScope = if ($env:ACTIVITY_TEST_SCOPE) { $env:ACTIVITY_TEST_SCOPE } else { 'public' }
$CombinedSql = Join-Path $ActivityDir ('.run-activity.{0}.sql' -f ([guid]::NewGuid().ToString('N')))
$CombinedSqlContainer = '{0}/activities/{1}/{2}' -f $WorkspaceRepoRoot, $ActivityName, [IO.Path]::GetFileName($CombinedSql)
$UseDocker = [bool](Get-Command docker -ErrorAction SilentlyContinue)
$CombinedSqlTarget = if ($UseDocker) { $CombinedSqlContainer } else { $CombinedSql }

if (-not (Test-Path $ActivityDir -PathType Container)) {
  Write-Host "ERROR: no existe la actividad '$ActivityName'." -ForegroundColor Red
  exit 1
}

if (-not (Test-Path $SubmissionSql -PathType Leaf)) {
  Write-Host "ERROR: falta '$SubmissionSql'." -ForegroundColor Red
  exit 1
}

if (-not ((Get-Item $SubmissionSql).Length -gt 0)) {
  Write-Host "ERROR: '$SubmissionSql' esta vacio." -ForegroundColor Red
  exit 1
}

if ($TestScope -ne 'public' -and $TestScope -ne 'private') {
  Write-Host "ERROR: ACTIVITY_TEST_SCOPE debe ser 'public' o 'private'." -ForegroundColor Red
  exit 1
}

New-Item -ItemType Directory -Force -Path $ActualDir | Out-Null

try {
  $combinedParts = @()
  if ((Test-Path $InputSql -PathType Leaf) -and ((Get-Item $InputSql).Length -gt 0)) {
    $combinedParts += Get-Content -Raw $InputSql
    $combinedParts += ''
  }
  $combinedParts += Get-Content -Raw $SubmissionSql
  [System.IO.File]::WriteAllText($CombinedSql, ($combinedParts -join [Environment]::NewLine), [System.Text.UTF8Encoding]::new($false))

  if ($UseDocker) {
    $output = & docker compose -f $ComposeFile exec -T workspace psql -v ON_ERROR_STOP=1 -X -q $DatabaseUrl --csv -f $CombinedSqlTarget
  }
  else {
    $output = & psql -v ON_ERROR_STOP=1 -X -q $DatabaseUrl --csv -f $CombinedSqlTarget
  }
  if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: el SQL de '$ActivityName' fallo dentro de psql." -ForegroundColor Red
    exit 1
  }

  [System.IO.File]::WriteAllText(
    $ActualCsv,
    (($output -join [Environment]::NewLine) + [Environment]::NewLine),
    [System.Text.UTF8Encoding]::new($false)
  )

  if ($TestScope -eq 'private') {
    if (-not (Test-Path $PrivateExpectedCsv -PathType Leaf)) {
      Write-Host "ERROR: se pidio validacion privada, pero no existe '$PrivateExpectedCsv'." -ForegroundColor Red
      exit 1
    }

    $actualText = ((Get-Content -Raw $ActualCsv).Replace("`r`n", "`n")).TrimEnd("`n")
    $expectedText = ((Get-Content -Raw $PrivateExpectedCsv).Replace("`r`n", "`n")).TrimEnd("`n")
    if ($actualText -ne $expectedText) {
      Write-Host "ERROR: la salida no coincide con el expected privado." -ForegroundColor Red
      exit 1
    }
  }
  elseif (Test-Path $PublicExpectedCsv -PathType Leaf) {
    $actualText = ((Get-Content -Raw $ActualCsv).Replace("`r`n", "`n")).TrimEnd("`n")
    $expectedText = ((Get-Content -Raw $PublicExpectedCsv).Replace("`r`n", "`n")).TrimEnd("`n")
    if ($actualText -ne $expectedText) {
      Write-Host "ERROR: la salida no coincide con el expected publico." -ForegroundColor Red
      exit 1
    }
  }
  else {
    $rows = Get-Content $ActualCsv
    if (-not $rows -or $rows.Count -eq 0) {
      Write-Host "ERROR: no se genero salida CSV." -ForegroundColor Red
      exit 1
    }
  }

  Write-Host "OK: $ActivityName -> $ActualCsv"
}
finally {
  if (Test-Path $CombinedSql) {
    Remove-Item $CombinedSql -Force -ErrorAction SilentlyContinue
  }
}
