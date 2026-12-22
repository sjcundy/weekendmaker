@echo off
rem Read-only: checks every game folder and ISO on the card and lists anything the PSP would show as Corrupted Data
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Test-PspCard.ps1" %*
pause
