# Apply ERP incremental menu SQL and compile backend
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot\..

function Apply-Sql($relPath, $label) {
  if (-not (Test-Path $relPath)) {
    Write-Host "==> skip missing $relPath"
    return
  }
  Write-Host "==> apply $label"
  Get-Content $relPath -Raw -Encoding UTF8 |
    mysql -uroot -p123456 --default-character-set=utf8mb4
}

Apply-Sql 'backend\sql\add_erp_guanjiapo_reverse_20261202.sql' 'ERP core tables/menus'
Apply-Sql 'backend\sql\add_erp_reconcile_expense_20261202.sql' 'reconcile/expense menus'
Apply-Sql 'backend\sql\add_erp_stock_extra_20261202.sql' 'stock extra menus'
Apply-Sql 'backend\sql\update_wms_marketing_menu_20261202.sql' 'wms/marketing menus'
Apply-Sql 'backend\sql\add_erp_relations_20261202.sql' 'ERP table relations/stock ledger'
Apply-Sql 'backend\sql\add_erp_relations_menu_20261202.sql' 'relations flow menu'
Apply-Sql 'backend\sql\add_erp_stock_transfer_check_20261202.sql' 'transfer warehouse_to'
Apply-Sql 'backend\sql\add_erp_s7_s8_20261202.sql' 'S7 project/hr/asset + S8'

Write-Host '==> mvn compile'
& .\tools\apache-maven-3.9.6\bin\mvn.cmd -f backend\pom.xml -DskipTests compile
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Write-Host 'OK: SQL applied and backend compiled. Restart backend then re-login.'
