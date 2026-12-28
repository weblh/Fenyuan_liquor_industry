# One-shot release build: SQL (optional) + jar + frontend dist
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

Write-Host '==> preflight' -ForegroundColor Cyan
& powershell -NoProfile -ExecutionPolicy Bypass -File .\deploy\preflight.ps1
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$skipSql = $env:FYL_SKIP_SQL -eq '1'
if (-not $skipSql) {
  Write-Host '==> ERP SQL + compile' -ForegroundColor Cyan
  & powershell -NoProfile -ExecutionPolicy Bypass -File .\deploy\run-erp-sql-and-compile.ps1
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

Write-Host '==> mvn package' -ForegroundColor Cyan
& .\tools\apache-maven-3.9.6\bin\mvn.cmd -f backend\pom.xml -DskipTests package
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host '==> frontend build' -ForegroundColor Cyan
Push-Location frontend
try {
  if (-not (Test-Path 'node_modules')) { npm install }
  npm run build
  if ($LASTEXITCODE -ne 0) { throw "frontend build failed" }
} finally {
  Pop-Location
}

Write-Host ''
Write-Host 'Release artifacts:' -ForegroundColor Green
Write-Host "  backend\target\admin.jar"
Write-Host "  frontend\dist\  (upload contents to /www/wwwroot/fyl/frontend/)"
Write-Host 'See deploy\release-checklist.md'
