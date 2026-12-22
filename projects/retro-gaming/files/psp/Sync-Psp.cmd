@echo off
rem ONE BUTTON: back up saves, then update emulators, ROMs, PS1/PSP games and BIOS on the PSP card, and clean out old card folders.
rem Options (add after the .ps1 path below or run from PowerShell): -WhatIf  -NoPrune  -Card E
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0_system\Sync-Psp.ps1" %*
pause
