@echo off
rem Read-only check: apps installed, Adrenaline plugin line, every PSP ISO and PS1 EBOOT, what is on the card
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Test-VitaCard.ps1" %*
pause
