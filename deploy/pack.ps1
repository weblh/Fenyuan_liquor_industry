# Pack Fenyuan_liquor_industry frontend + backend into nginx apps/Fenyuan_liquor_industry
$ErrorActionPreference = 'Stop'

$Root = Split-Path -Parent $PSScriptRoot
$NginxApps = 'D:\E\nginx-1.26.3\nginx-1.26.3\apps\Fenyuan_liquor_industry'
$Frontend = Join-Path $Root 'frontend'
$Backend = Join-Path $Root 'backend'

Write-Host '==> Build frontend (base=/Fenyuan_liquor_industry/)' -ForegroundColor Cyan
Push-Location $Frontend
try {
  if (-not (Test-Path 'node_modules')) {
    npm install
  }
  npm run build
} finally {
  Pop-Location
}

Write-Host '==> Build backend jar' -ForegroundColor Cyan
$MvnCandidates = @(
  (Join-Path $Root 'tools\apache-maven-3.9.6\bin\mvn.cmd'),
  (Join-Path $Root 'tools\maven\bin\mvn.cmd'),
  'mvn'
)
$Mvn = $MvnCandidates | Where-Object {
  $_ -eq 'mvn' -or (Test-Path $_)
} | Select-Object -First 1
if (-not $Mvn) { throw 'mvn not found. Install Maven or place it under tools/apache-maven-3.9.6' }

Push-Location $Backend
try {
  & $Mvn -q -DskipTests package
  if ($LASTEXITCODE -ne 0) { throw "Maven package failed with exit $LASTEXITCODE" }
} finally {
  Pop-Location
}

$JarSrc = Join-Path $Backend 'target\admin.jar'
if (-not (Test-Path $JarSrc)) {
  throw "Backend jar not found: $JarSrc"
}

Write-Host "==> Deploy to $NginxApps" -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $NginxApps | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $NginxApps 'app') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $NginxApps 'logs') | Out-Null

# Clear old frontend assets; keep app/, logs/ only（已取消 Windows 服务开机自启）
$Keep = @('app', 'logs')
Get-ChildItem $NginxApps -Force | Where-Object {
  $_.Name -notin $Keep
} | Remove-Item -Recurse -Force

$Dist = Join-Path $Frontend 'dist'
Copy-Item -Path (Join-Path $Dist '*') -Destination $NginxApps -Recurse -Force
Copy-Item -Path $JarSrc -Destination (Join-Path $NginxApps 'app\admin.jar') -Force

Write-Host 'Done.' -ForegroundColor Green
Write-Host '  Packed to nginx apps\Fenyuan_liquor_industry (no Windows service / no autostart)'
Write-Host '  Local run: IDE or java -jar backend\target\admin.jar --spring.profiles.active=prod'
