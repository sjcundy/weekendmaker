<#
.SYNOPSIS
  Copies the BIOS files the Vita's RetroArch cores need from the OneDrive BIOS library to ux0:data\retroarch\system\.

.DESCRIPTION
  By default only the files listed under Bios for enabled systems that have games on the card are copied (the whole
  library is several GB; the Vita card is small). BiosSub puts a file in a subfolder (neogeo.zip -> system\fbneo\).
  -All copies the whole library instead.
  Adds new and newer files only; never deletes anything on the card. Missing library files are listed.
  BIOS files are mine to supply; nothing is downloaded.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Sync-VitaBios.ps1            # listed files only
  powershell -ExecutionPolicy Bypass -File .\Sync-VitaBios.ps1 -WhatIf    # list what would copy
#>
[CmdletBinding()]
param(
    [string]$Source,
    [string]$Card,
    [string[]]$Systems,
    [switch]$All,
    [switch]$WhatIf,
    [switch]$NoTranscript
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'VitaCommon.ps1')
if (-not $Source) { $Source = $VitaBiosLib }
if ($Systems) { $Systems = @($Systems | ForEach-Object { $_ -split '[,; ]+' } | Where-Object { $_ }) }

$c = Find-VitaCard $Card
if (-not (Test-Path -LiteralPath $Source)) { throw "BIOS library not found: $Source" }
$log = if ($NoTranscript) { Join-Path $VitaWorkspace ('_logs\sync-vita-bios-{0:yyyy-MM-dd}.log' -f (Get-Date)) } else { Start-VitaLog 'sync-vita-bios' }
New-Item -ItemType Directory -Force -Path (Split-Path $log) | Out-Null
trap { Write-Host "ERROR: $_"; if (-not $NoTranscript) { Stop-Transcript | Out-Null }; break }

$dest = Join-Path $c.Root $VitaLayout.Paths.Bios
Format-VitaCardLine $c
"Source $Source"
"Dest   $dest"
if ($WhatIf) { "WHATIF: nothing will be written" }

if ($All) {
    Invoke-VitaRobo $Source $dest @('*.*') @('/E','/XF','desktop.ini') $log -List:$WhatIf
} else {
    $rows = @()
    foreach ($s in (Select-VitaSystems $Systems)) {
        # only systems that have games on the card (keeps the small card free of unused BIOS)
        $home_ = Join-Path $c.Root (Get-VitaSystemPath $s)
        if (-not (Test-Path -LiteralPath $home_) -or -not (Get-ChildItem -LiteralPath $home_ -File -Recurse -Force | Select-Object -First 1)) { continue }
        foreach ($b in @($s.Bios)) {
            if (-not $b) { continue }
            $src = Join-Path $Source $b
            $sub = if ($s.BiosSub) { Join-Path $dest $s.BiosSub } else { $dest }
            $dst = Join-Path $sub (Split-Path $b -Leaf)
            $state = 'missing from library'
            if (Test-Path -LiteralPath $src) {
                $si = Get-Item -LiteralPath $src -Force
                $di = if (Test-Path -LiteralPath $dst) { Get-Item -LiteralPath $dst -Force }
                if ($di -and $di.Length -eq $si.Length -and $di.LastWriteTimeUtc -ge $si.LastWriteTimeUtc.AddSeconds(-2)) { $state = 'up to date' }
                else {
                    $state = 'copied'
                    if (-not $WhatIf) {
                        New-Item -ItemType Directory -Force -Path $sub | Out-Null
                        Copy-Item -LiteralPath $src -Destination $dst -Force
                        (Get-Item -LiteralPath $dst -Force).LastWriteTimeUtc = $si.LastWriteTimeUtc
                    }
                    Add-Content -LiteralPath $log -Value ("{0:s} copied {1} -> {2}" -f (Get-Date), $src, $dst)
                }
            }
            $rows += [pscustomobject]@{ System = $s.Slug; File = $(if ($s.BiosSub) { "$($s.BiosSub)\$b" } else { $b }); State = $state }
        }
    }
    $rows | Sort-Object File -Unique | Sort-Object System | Format-Table -AutoSize | Out-String -Width 200
    $miss = @($rows | Where-Object State -eq 'missing from library' | Sort-Object File -Unique)
    if ($miss.Count) { Write-Warning ("Not in the BIOS library (the systems that need them won't start, or run in HLE mode): {0}" -f (($miss.File) -join ', ')) }
}
if (-not $WhatIf) { Reset-VitaAttributes $dest }
""
"Done."
if (-not $NoTranscript) { Stop-Transcript | Out-Null }
