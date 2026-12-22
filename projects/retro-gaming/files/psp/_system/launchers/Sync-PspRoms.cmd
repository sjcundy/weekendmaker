@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Sync-PspRoms.ps1" %*
pause
