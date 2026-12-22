@echo off
rem Same as Sync-PspRoms.cmd, plus -Prune: deletes card ROM folders that are no longer a system's home (old PSP\RETROARCH\DOWNLOADS copies, PSP\ROMS). Card only, never OneDrive; folders holding saves are kept
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Sync-PspRoms.ps1" -Prune
pause
