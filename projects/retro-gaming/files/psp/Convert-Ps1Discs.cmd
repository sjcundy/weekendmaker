@echo off
rem Converts PS1 disc images in PS1\in (.cue+.bin, .chd, or .m3u for multi-disc) to PSP EBOOT .pbp files in PS1\out. Needs PSXPackager in Tools\PSXPackager
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0_system\Convert-Ps1Discs.ps1" %*
pause
