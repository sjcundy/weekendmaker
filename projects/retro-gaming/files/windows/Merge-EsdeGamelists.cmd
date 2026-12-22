@echo off
rem Merge Pi ES-DE metadata into local ES-DE gamelists. Close ES-DE first.
rem   Merge-EsdeGamelists.cmd            merge systems whose Pi export changed
rem   Merge-EsdeGamelists.cmd -DryRun    show what would change
rem   Merge-EsdeGamelists.cmd -Force     merge every system
rem   Merge-EsdeGamelists.cmd -Register  create the scheduled task (logon + daily 07:30), once
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Merge-EsdeGamelists.ps1" %*
pause
