@echo off
rem Full Sync-Vita run for only the systems you type (for a small card). Slugs are the library folder names.
set /p VITASYS=Systems to sync, comma separated (e.g. psp,psx,snes,gba): 
if "%VITASYS%"=="" goto :eof
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Sync-Vita.ps1" -Systems "%VITASYS%" %*
pause
