@echo off
rem Shows library size per system, what would copy and whether it fits. Writes nothing
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Sync-Vita.ps1" -WhatIf %*
pause
