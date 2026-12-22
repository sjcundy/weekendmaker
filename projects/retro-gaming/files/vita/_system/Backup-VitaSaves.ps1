<#
.SYNOPSIS
  Backs up everything on the Vita's ux0: that the Vita writes itself (saves, states, settings) to OneDrive.

.DESCRIPTION
  ux0:                                   ->  Gaming\Vita\_saves\latest\
    data\retroarch\        RetroArch config, savefiles, savestates, playlists (assets, databases, BIOS etc. skipped)
    data\DaedalusX64\      N64 SaveGames, SaveStates, Configs (Roms and caches skipped)
    pspemu\PSP\SAVEDATA\   PSP and PS1 game saves (Adrenaline)
    pspemu\seplugins\      Adrenaline plugin list and configs, if present
    pspemu\adrenaline\     Adrenaline settings, if present
    user\00\savedata\      native Vita game saves (encrypted to this console; restore only to this Vita)
    tai\                   ux0:tai\config.txt plugin list, if present (ur0:tai is not visible over USB)
    data\tai-backup\       your copy of ur0:tai\config.txt (make it in VitaShell after any plugin change)
  Copies new and newer files only and never deletes from the backup, so a damaged card cannot wipe it.
  Then zips latest\ to Gaming\Vita\_saves\archive\vita-saves-<yyyy-MM-dd>.zip (one per day) and keeps the newest 30.
  Read-only on the Vita.

  Restore: VitaShell USB connection, then copy the folder you need from latest\ (or an archive zip) back to the same path on ux0:.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Backup-VitaSaves.ps1
  powershell -ExecutionPolicy Bypass -File .\Backup-VitaSaves.ps1 -WhatIf
#>
[CmdletBinding()]
param(
    [string]$Card,
    [switch]$WhatIf,
    [switch]$NoArchive,
    [int]$KeepArchives = 30,
    [switch]$NoTranscript
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'VitaCommon.ps1')

$c = Find-VitaCard $Card
$log = if ($NoTranscript) { Join-Path $VitaWorkspace ('_logs\backup-vita-saves-{0:yyyy-MM-dd}.log' -f (Get-Date)) } else { Start-VitaLog 'backup-vita-saves' }
New-Item -ItemType Directory -Force -Path (Split-Path $log) | Out-Null
trap { Write-Host "ERROR: $_"; if (-not $NoTranscript) { Stop-Transcript | Out-Null }; break }

$saveRoot = Join-Path $VitaWorkspace '_saves'
$latest   = Join-Path $saveRoot 'latest'
$archive  = Join-Path $saveRoot 'archive'
Format-VitaCardLine $c
"Backup $latest"
"Log    $log"
if ($WhatIf) { "WHATIF: nothing will be written" }

$ra = $VitaLayout.Paths.RetroArch
$jobs = @(
    @{ Path = $ra; Skip = @('assets','autoconfig','cheats','database','filters','overlays','shaders','system','downloads','thumbnails','info','layouts','logs','cores') | ForEach-Object { Join-Path $ra $_ } }
    @{ Path = 'data\DaedalusX64'; Skip = @('Roms','ShaderCache','ShaderCache_F3D','Resources','Textures','Languages','Overlays','Shaders') | ForEach-Object { Join-Path 'data\DaedalusX64' $_ } }
    @{ Path = 'pspemu\PSP\SAVEDATA'; Skip = @() }
    @{ Path = 'pspemu\seplugins';    Skip = @() }
    @{ Path = 'pspemu\adrenaline';   Skip = @() }
    @{ Path = 'user\00\savedata';    Skip = @() }
    @{ Path = 'tai';                 Skip = @() }
    @{ Path = 'data\tai-backup';     Skip = @() }   # copy of ur0:tai\config.txt kept on ux0: so it gets backed up
)

$rows = foreach ($j in $jobs) {
    $src = Join-Path $c.Root $j.Path
    if (-not (Test-Path -LiteralPath $src)) { continue }
    $dst = Join-Path $latest $j.Path
    $xd = @($j.Skip | ForEach-Object { Join-Path $c.Root $_ })
    $extra = @('/E')
    if ($xd.Count) { $extra += @('/XD') + $xd }
    Invoke-VitaRobo $src $dst @('*.*') $extra $log -List:$WhatIf
    $f = @(Get-ChildItem -LiteralPath $src -File -Recurse -Force | Where-Object {
        $p = $_.FullName; -not ($xd | Where-Object { $p.StartsWith($_ + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase) }) })
    [pscustomobject]@{ 'ux0: folder' = $j.Path; Files = $f.Count; MB = [Math]::Round((($f | Measure-Object Length -Sum).Sum / 1MB), 1) }
}
$rows | Format-Table -AutoSize | Out-String -Width 200

if (-not $WhatIf -and -not $NoArchive -and (Test-Path -LiteralPath $latest) -and (Get-ChildItem -LiteralPath $latest -Recurse -File -Force | Select-Object -First 1)) {
    New-Item -ItemType Directory -Force -Path $archive | Out-Null
    $zip = Join-Path $archive ('vita-saves-{0:yyyy-MM-dd}.zip' -f (Get-Date))
    Compress-Archive -Path (Join-Path $latest '*') -DestinationPath $zip -CompressionLevel Optimal -Force
    "Archive {0}  ({1:N1} MB)" -f $zip, ((Get-Item -LiteralPath $zip).Length / 1MB)
    $old = @(Get-ChildItem -LiteralPath $archive -File -Filter 'vita-saves-*.zip' | Sort-Object Name -Descending | Select-Object -Skip $KeepArchives)
    foreach ($o in $old) { Remove-Item -LiteralPath $o.FullName -Force }
    if ($old.Count) { "Removed $($old.Count) archive zip(s) older than the newest $KeepArchives" }
}
""
"Done. The Vita was only read."
if (-not $NoTranscript) { Stop-Transcript | Out-Null }
