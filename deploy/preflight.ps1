# Release preflight: check required files (no DB, no compile)
$ErrorActionPreference = 'Continue'
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

function Check-Path($path, $label) {
  if (Test-Path $path) {
    Write-Host "[OK] $label" -ForegroundColor Green
    return $true
  }
  Write-Host "[MISS] $label -> $path" -ForegroundColor Red
  return $false
}

$ok = $true
$ok = (Check-Path 'deploy\nginx-gdcsr-fyl.conf' 'nginx conf') -and $ok
$ok = (Check-Path 'deploy\run-erp-sql-and-compile.ps1' 'SQL/compile script') -and $ok
$ok = (Check-Path 'docs\deploy-fyl.md' 'deploy docs') -and $ok
$ok = (Check-Path 'docs\guanjiapo\roadmap.md' 'roadmap') -and $ok
$ok = (Check-Path 'backend\sql\add_erp_guanjiapo_reverse_20261202.sql' 'ERP main SQL') -and $ok
$ok = (Check-Path 'backend\src\main\java\com\fenyuan\liquor\modules\erp\bill\ErpBillService.java' 'ErpBillService') -and $ok
$ok = (Check-Path 'frontend\src\pages\erp\base\reconcile.jsx' 'reconcile page') -and $ok
$ok = (Check-Path 'frontend\src\pages\erp\wms\workbench.jsx' 'wms workbench') -and $ok
$ok = (Check-Path 'frontend\src\pages\erp\marketing\workbench.jsx' 'marketing workbench') -and $ok

Write-Host ''
Write-Host 'Build artifacts (should exist before upload):' -ForegroundColor Cyan
Check-Path 'frontend\dist\index.html' 'frontend dist/index.html' | Out-Null
Check-Path 'backend\target\admin.jar' 'backend admin.jar' | Out-Null

Write-Host ''
if ($ok) {
  Write-Host 'Preflight OK. Next: run-erp-sql-and-compile.ps1 then build/upload (see release-checklist.md)' -ForegroundColor Green
  exit 0
}
Write-Host 'Preflight FAILED: fix missing files first.' -ForegroundColor Red
exit 1
