<#
.SYNOPSIS
  Converts PS1 disc images in Gaming\PSP\PS1\in\ to PSP EBOOT .pbp files in Gaming\PSP\PS1\out\ with PSXPackager.

.DESCRIPTION
  Input (my own disc images), in PS1\in\:
    - Single disc:  Game (USA).cue + its .bin files, or Game (USA).chd
    - Multi-disc:   one .m3u listing the discs' .cue (or .chd) files in order, named like the game
                    ("Final Fantasy VII (USA).m3u"); the discs it lists are not converted separately
  Output: PS1\out\<same name>.pbp, compression level 9. Existing outputs are skipped.
  Checks each output is a valid PS1 EBOOT. Never touches the ROM library: review the .pbp files,
  then move them into RetroPie\roms\psx\ yourself; Sync-Psp.cmd copies them to the card from there.

  Needs PSXPackager (CLI) extracted anywhere under Gaming\PSP\Tools\PSXPackager\ and the .NET 8 Runtime (x64).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Convert-Ps1Discs.ps1
  powershell -ExecutionPolicy Bypass -File .\Convert-Ps1Discs.ps1 -WhatIf     # list what would convert
#>
[CmdletBinding()]
param(
    [int]$Level = 9,
    [switch]$WhatIf
)
$ErrorActionPreference = 'Stop'
$ws     = Split-Path $PSScriptRoot -Parent
$inDir  = Join-Path $ws 'PS1\in'
$outDir = Join-Path $ws 'PS1\out'
$tool   = Join-Path $ws 'Tools\PSXPackager'
New-Item -ItemType Directory -Force -Path $inDir, $outDir, $tool | Out-Null

$logDir = Join-Path $ws '_logs'
New-Item -ItemType Directory -Force -Path $logDir | Out-Null
Start-Transcript -Path (Join-Path $logDir ('convert-ps1-console-{0:yyyy-MM-dd}.log' -f (Get-Date))) -Append | Out-Null
trap { Write-Host "ERROR: $_"; Stop-Transcript | Out-Null; break }

$exe = Get-ChildItem -LiteralPath $tool -Recurse -File -Filter 'psxpackager.exe' -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $exe) {
    throw "psxpackager.exe not found under $tool. Download psxpackager-win-x64.zip from github.com/RupertAvery/PSXPackager/releases and extract it there."
}
$probe = (& $exe.FullName --version 2>&1 | Out-String)
if ($probe -match 'install|\.NET|framework|hostfxr') {
    throw "psxpackager.exe needs the .NET 8 Runtime (x64): dotnet.microsoft.com/download/dotnet/8.0. Install it, then re-run.`n$probe"
}
"Version $($probe.Trim())"
"Tool   $($exe.FullName)"
"In     $inDir"
"Out    $outDir"
if ($WhatIf) { "WHATIF: nothing will be written" }

# multi-disc sets first; remember which discs they cover
$covered = @{}
$jobs = @()
foreach ($m in (Get-ChildItem -LiteralPath $inDir -Filter '*.m3u' -File)) {
    foreach ($line in (Get-Content -LiteralPath $m.FullName)) {
        $t = $line.Trim(); if ($t -and -not $t.StartsWith('#')) { $covered[(Split-Path $t -Leaf).ToLower()] = $true }
    }
    $jobs += $m
}
$jobs += @(Get-ChildItem -LiteralPath $inDir -File | Where-Object {
    $_.Extension -in '.cue', '.chd' -and -not $covered.ContainsKey($_.Name.ToLower()) })
if (-not $jobs.Count) { "Nothing to convert. Put .cue+.bin, .chd or .m3u files in $inDir."; Stop-Transcript | Out-Null; return }

function Test-PopsPbp([string]$Path) {
    $fs = [IO.File]::OpenRead($Path)
    try {
        $br = New-Object IO.BinaryReader($fs)
        if ([Text.Encoding]::ASCII.GetString($br.ReadBytes(4)) -ne "`0PBP") { return $false }
        $fs.Position = 0x24; $fs.Position = $br.ReadUInt32()
        $sig = [Text.Encoding]::ASCII.GetString($br.ReadBytes(12))
        return ($sig -eq 'PSISOIMG0000' -or $sig -eq 'PSTITLEIMG00')
    } finally { $fs.Dispose() }
}

$rows = foreach ($j in $jobs) {
    $out = Join-Path $outDir ($j.BaseName + '.pbp')
    if (Test-Path -LiteralPath $out) { [pscustomobject]@{ Input = $j.Name; Result = 'skipped (output exists)' }; continue }
    if ($WhatIf) { [pscustomobject]@{ Input = $j.Name; Result = 'would convert' }; continue }
    Write-Host "converting $($j.Name)"
    & $exe.FullName -i $j.FullName -o $outDir -l $Level -s
    $ok = (Test-Path -LiteralPath $out) -and (Test-PopsPbp $out)
    [pscustomobject]@{
        Input  = $j.Name
        Result = $(if ($ok) { 'OK  {0:N0} MB' -f ((Get-Item -LiteralPath $out).Length / 1MB) } elseif (Test-Path -LiteralPath $out) { 'FAILED: output is not a PS1 EBOOT' } else { "FAILED (exit $LASTEXITCODE)" })
    }
}
""
$rows | Format-Table -AutoSize | Out-String -Width 200
"Next: check the names (Redump/No-Intro style), move the .pbp files into RetroPie\roms\psx\, then run Sync-Psp.cmd."
"You can delete the inputs from PS1\in\ once the .pbp is in the library."
Stop-Transcript | Out-Null
