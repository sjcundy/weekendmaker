@echo off
rem Same as Sync-VitaRoms.cmd, plus -Prune: removes card ROM folders of disabled systems and ROMs no longer in the library. Vita only, never OneDrive; folders holding saves are kept
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Sync-VitaRoms.ps1" -Prune %*
pause
