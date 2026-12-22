<#
.SYNOPSIS
  Backs up everything on the PSP card that the PSP writes itself (saves, states, settings) to OneDrive.

.DESCRIPTION
  Card                                   ->  Gaming\PSP\_saves\latest\
    PSP\SAVEDATA\        (PSP and PS1 game saves, ARK-4 settings)
    PSP\RETROARCH\       (RetroArch config, saves, states; DOWNLOADS and SYSTEM skipped)
    PSP\GAME\<emulator>\ (each standalone emulator's folder: saves, states, configs; its ROM folders skipped)
    SEPLUGINS\           (plugin list and configs, if present)
  Copies new and newer files only and never deletes from the backup, so a damaged card cannot wipe it.
  Then zips latest\ to Gaming\PSP\_saves\archive\psp-saves-<yyyy-MM-dd>.zip (one per day; a second run the same day replaces it)
  and keeps the newest 30 zips (-KeepArchives).
  Read-only on the card.

  Restore: copy the folder you need from latest\ (or from an archive zip) back onto the card root, same path.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Backup-PspSaves.ps1            # auto-detect card, back up
  powershell -ExecutionPolicy Bypass -File .\Backup-PspSaves.ps1 -WhatIf    # list what would copy
#>
[CmdletBinding()]
param(
    [string]$Card,
    [switch]$WhatIf,
    [switch]$NoArchive,
    [int]$KeepArchives = 30     # newest daily zips kept in _saves\archive; older ones are deleted
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'PspCommon.ps1')

$c = Find-PspCard $Card
$log = Start-PspLog 'backup-psp-saves'
trap { Write-Host "ERROR: $_"; Stop-Transcript | Out-Null; break }

$saveRoot = Join-Path $PspWorkspace '_saves'
$latest   = Join-Path $saveRoot 'latest'
$archive  = Join-Path $saveRoot 'archive'
"Card   $($c.Root)"
"Backup $latest"
"Log    $log"
if ($WhatIf) { "WHATIF: nothing will be written" }

# (card relative path, folders to skip as card relative paths)
$jobs = New-Object System.Collections.Generic.List[object]
$jobs.Add(@{ Path = 'PSP\SAVEDATA';  Skip = @() })
$jobs.Add(@{ Path = 'PSP\RETROARCH'; Skip = @('PSP\RETROARCH\DOWNLOADS', 'PSP\RETROARCH\SYSTEM') })
foreach ($e in $PspLayout.Emulators) {
    $romDirs = @($PspLayout.Systems | Where-Object { $_.Player -eq $e.CardFolder } | ForEach-Object { $_.Path })
    $jobs.Add(@{ Path = "PSP\GAME\$($e.CardFolder)"; Skip = $romDirs })
}
$jobs.Add(@{ Path = 'SEPLUGINS'; Skip = @() })

$rows = foreach ($j in $jobs) {
    $src = Join-Path $c.Root $j.Path
    if (-not (Test-Path -LiteralPath $src)) { continue }
    $dst = Join-Path $latest $j.Path
    $xd = @($j.Skip | ForEach-Object { Join-Path $c.Root $_ })
    $extra = @('/E')
    if ($xd.Count) { $extra += @('/XD') + $xd }
    Invoke-PspRobo $src $dst @('*.*') $extra $log -List:$WhatIf
    $f = @(Get-ChildItem -LiteralPath $src -File -Recurse -Force | Where-Object {
        $p = $_.FullName; -not ($xd | Where-Object { $p.StartsWith($_ + '\', [StringComparison]::OrdinalIgnoreCase) }) })
    [pscustomobject]@{ 'Card folder' = $j.Path; Files = $f.Count; MB = [Math]::Round((($f | Measure-Object Length -Sum).Sum / 1MB), 1) }
}
$rows | Format-Table -AutoSize | Out-String -Width 200

if (-not $WhatIf -and -not $NoArchive -and (Test-Path -LiteralPath $latest)) {
    New-Item -ItemType Directory -Force -Path $archive | Out-Null
    $zip = Join-Path $archive ('psp-saves-{0:yyyy-MM-dd}.zip' -f (Get-Date))
    Compress-Archive -Path (Join-Path $latest '*') -DestinationPath $zip -CompressionLevel Optimal -Force
    "Archive {0}  ({1:N1} MB)" -f $zip, ((Get-Item -LiteralPath $zip).Length / 1MB)
    $old = @(Get-ChildItem -LiteralPath $archive -File -Filter 'psp-saves-*.zip' | Sort-Object Name -Descending | Select-Object -Skip $KeepArchives)
    foreach ($o in $old) { Remove-Item -LiteralPath $o.FullName -Force }
    if ($old.Count) { "Removed $($old.Count) archive zip(s) older than the newest $KeepArchives" }
}
""
"Done. The card was only read. Use Safely Remove before taking it out."
Stop-Transcript | Out-Null
