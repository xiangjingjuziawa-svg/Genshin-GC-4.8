@echo off
chcp 65001 >nul
title Juzi 4.8 Server (Original)
color 07
powershell -NoProfile -ExecutionPolicy Bypass -Command "Write-Host '============================================================' -ForegroundColor Cyan; Write-Host '   Juzi 4.8 Server - Original jar  (4.8.0 KeiLuna 2.0.3)' -ForegroundColor Cyan; Write-Host '   Dir: H:\YuanShenGC48\01_Server' -ForegroundColor Cyan; Write-Host '   Wait for loading complete then play' -ForegroundColor Cyan; Write-Host '   DO NOT CLOSE THIS WINDOW' -ForegroundColor Cyan; Write-Host '============================================================' -ForegroundColor Cyan"
echo.
cd /d "H:\原神GC4.8\01_服务端"
if not exist "grasscutter-4.8.0-cn.jar" (
  echo [ERROR] jar not found & pause & exit /b 1
)
"C:\Program Files\Java\jdk-17\bin\java.exe" -Xms512m -Xmx4g -Dfile.encoding=UTF-8 -Dsun.stdout.encoding=UTF-8 -Dsun.stderr.encoding=UTF-8 -jar "grasscutter-4.8.0-cn.jar"
echo.
echo Server exited
pause
