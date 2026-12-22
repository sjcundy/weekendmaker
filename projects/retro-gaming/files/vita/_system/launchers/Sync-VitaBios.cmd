@echo off
rem Copies the BIOS files the systems on the card need to ux0:data\retroarch\system
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Sync-VitaBios.ps1" %*
pause
