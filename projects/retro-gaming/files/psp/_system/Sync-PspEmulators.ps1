<#
.SYNOPSIS
  Installs or updates the standalone PSP emulators on the PSP microSD card.

.DESCRIPTION
  For each emulator in psp-layout.psd1:
    Emulators\<Folder>\GAME\<CardFolder>\  ->  <Card>:\PSP\GAME\<CardFolder>\
  then copies the BIOS files that emulator needs from RetroPieBIOS\BIOS into its card folder.
  Adds new and newer files only, so settings and saves the emulator wrote on the card are kept.
  Never deletes anything. RetroArch is not handled here (it is in Firmware\card-baseline).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Sync-PspEmulators.ps1            # auto-detect card, copy
  powershell -ExecutionPolicy Bypass -File .\Sync-PspEmulators.ps1 -WhatIf    # list what would copy
#>
[CmdletBinding()]
param(
    [string]$Card,
    [string]$BiosSource = 'C:\Gaming\RetroPie\RetroPieBIOS\BIOS',
    [switch]$WhatIf,
    [switch]$NoTranscript     # set when called from Sync-PspRoms.ps1, which already has a transcript running
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'PspCommon.ps1')

$c = Find-PspCard $Card
trap { Write-Host "ERROR: $_"; if (-not $NoTranscript) { Stop-Transcript | Out-Null }; break }
if ($NoTranscript) { $log = Join-Path $PspWorkspace ('_logs\sync-psp-emulators-{0:yyyy-MM-dd}.log' -f (Get-Date)) }
else               { $log = Start-PspLog 'sync-psp-emulators' }

"Emulators -> $($c.Root)PSP\GAME   (log $log)"
if ($WhatIf) { "WHATIF: nothing will be written" }

$rows = foreach ($e in $PspLayout.Emulators) {
    $src = Join-Path $PspWorkspace "Emulators\$($e.Folder)\GAME\$($e.CardFolder)"
    $dst = Join-Path $c.Root "PSP\GAME\$($e.CardFolder)"
    if (-not (Test-Path -LiteralPath (Join-Path $src 'EBOOT.PBP'))) {
        Write-Warning "$($e.Folder): no prepared program folder at $src; skipped"
        continue
    }
    $was = Test-Path -LiteralPath (Join-Path $dst 'EBOOT.PBP')
    Invoke-PspRobo $src $dst @('*.*') @('/E') $log -List:$WhatIf

    $biosNote = @()
    foreach ($b in $e.Bios) {
        $bs = Join-Path $BiosSource $b
        if (-not (Test-Path -LiteralPath $bs)) { $biosNote += "$b MISSING in BIOS library"; continue }
        $bd = Join-Path $dst $b
        $same = (Test-Path -LiteralPath $bd) -and ((Get-FileHash -LiteralPath $bs -Algorithm MD5).Hash -eq (Get-FileHash -LiteralPath $bd -Algorithm MD5).Hash)
        if (-not $same -and -not $WhatIf) { Copy-Item -LiteralPath $bs -Destination $bd -Force }
        $biosNote += $(if ($same) { "$b ok" } else { "$b copied" })
    }
    if (-not $WhatIf) { Reset-PspAttributes $dst }
    [pscustomobject]@{
        CardFolder = $e.CardFolder
        Version    = $e.Version
        State      = $(if ($was) { 'on card, refreshed' } else { 'installed' })
        Bios       = ($biosNote -join ', ')
    }
}
$rows | Format-Table -AutoSize | Out-String -Width 200
if (-not $NoTranscript) {
    "Done. Use Safely Remove before taking the card out, and power the PSP fully off before inserting it."
    Stop-Transcript | Out-Null
}
