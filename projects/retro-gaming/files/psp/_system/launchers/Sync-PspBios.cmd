@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Sync-PspBios.ps1" %*
pause
