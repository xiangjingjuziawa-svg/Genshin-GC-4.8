@echo off
chcp 65001 >nul
title Juzi 4.8 Server (Self-built)
color 07
powershell -NoProfile -ExecutionPolicy Bypass -Command "Write-Host '============================================================' -ForegroundColor Green; Write-Host '   Juzi 4.8 Server - Self-built (source compiled)' -ForegroundColor Green; Write-Host '   Dir: H:\YuanShenGC48\01_Server' -ForegroundColor Green; Write-Host '   Wait for loading complete then play' -ForegroundColor Green; Write-Host '   DO NOT CLOSE THIS WINDOW' -ForegroundColor Green; Write-Host '============================================================' -ForegroundColor Green"
echo.
cd /d "H:\原神GC4.8\01_服务端"
"C:\Program Files\Java\jdk-17\bin\java.exe" -Xms512m -Xmx4g -Dfile.encoding=UTF-8 -Dsun.stdout.encoding=UTF-8 -Dsun.stderr.encoding=UTF-8 -Dgrasscutter.console.plain=true -cp "grasscutter-48built.jar;libs48\*" emu.grasscutter.Grasscutter
echo.
echo Server exited
pause
