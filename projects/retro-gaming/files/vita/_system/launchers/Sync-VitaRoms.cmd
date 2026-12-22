@echo off
rem Copies games for every enabled system in vita-layout.psd1 (space check first). Deletes nothing
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Sync-VitaRoms.ps1" %*
pause
