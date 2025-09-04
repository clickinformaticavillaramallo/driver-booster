# run-driverbooster.ps1
$mediafireUrl = "https://www.mediafire.com/file/dtgv9urus6vnybs/DriverBoosterPortable.exe/file"
$tmpExe = "$env:TEMP\DriverBoosterPortable.exe"

Write-Host "[*] Descargando Driver Booster Portable..." -ForegroundColor Yellow

# MediaFire: extraemos el enlace directo
$downloadPage = Invoke-WebRequest -Uri $mediafireUrl -UseBasicParsing
$directLink = ($downloadPage.Links | Where-Object href -like "*download*").href
if (-not $directLink) { $directLink = $mediafireUrl -replace "/file/", "/download/" }

Invoke-WebRequest -Uri $directLink -OutFile $tmpExe -UseBasicParsing

Unblock-File -Path $tmpExe
Start-Process $tmpExe -Wait