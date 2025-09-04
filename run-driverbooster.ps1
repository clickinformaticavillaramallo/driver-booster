# run-driverbooster.ps1
$exeUrl = "https://github.com/clickinformaticavillaramallo/driver-booster/releases/download/1.0/DriverBoosterPortable.exe"
$tmpExe = "$env:TEMP\DriverBoosterPortable.exe"

Write-Host "[*] Descargando Driver Booster Portable..." -ForegroundColor Yellow
Invoke-WebRequest -Uri $exeUrl -OutFile $tmpExe -UseBasicParsing

Unblock-File -Path $tmpExe
Start-Process $tmpExe -Wait
