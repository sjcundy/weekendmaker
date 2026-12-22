@echo off
rem Writes one RetroArch playlist per system on the card, core preset
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\New-VitaPlaylists.ps1" %*
pause
