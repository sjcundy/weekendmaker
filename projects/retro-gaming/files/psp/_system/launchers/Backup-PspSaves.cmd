@echo off
rem Backs up saves, states and settings from the PSP card to Gaming\PSP\_saves (latest\ plus a dated zip in archive\). Read-only on the card
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Backup-PspSaves.ps1" %*
pause
