@echo off
rem Backs up saves, states and settings from the Vita to Gaming\Vita\_saves (latest\ plus a dated zip in archive\). Read-only on the Vita
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Backup-VitaSaves.ps1" %*
pause
