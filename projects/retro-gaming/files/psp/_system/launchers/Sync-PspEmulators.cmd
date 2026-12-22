@echo off
rem Installs or updates the standalone emulators (Emulators\<name>\GAME\<folder>) in the card's PSP\GAME, plus the BIOS files they need
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Sync-PspEmulators.ps1" %*
pause
