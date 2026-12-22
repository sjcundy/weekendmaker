@echo off
rem ONE BUTTON: back up Vita saves, then copy games, BIOS and RetroArch playlists to ux0: and clean out old card folders.
rem First on the Vita: VitaShell > START > USB connection (or put the SD2Vita card in a reader).
rem Options (add after the .ps1 path below or run from PowerShell): -Systems psp,snes  -WhatIf  -NoPrune  -Card E
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0_system\Sync-Vita.ps1" %*
pause
