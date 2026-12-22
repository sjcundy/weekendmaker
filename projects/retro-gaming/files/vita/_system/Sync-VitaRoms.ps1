<#
.SYNOPSIS
  Copies Vita-playable ROMs, PSP ISOs and PS1 EBOOTs from the OneDrive master library to the Vita (ux0:).

.DESCRIPTION
  Routing comes from vita-layout.psd1 (one home per system):
    - RetroArch systems:  <Source>\<system>\              ->  ux0:roms\<system>\
    - N64 (DaedalusX64):  <Source>\n64\                   ->  ux0:data\DaedalusX64\Roms\
    - PSP games:          <Source>\psp\*.iso|*.cso         ->  ux0:pspemu\ISO\
    - PS1 games:          <Source>\psx\**\*.pbp            ->  ux0:pspemu\PSP\GAME\<game name>\EBOOT.PBP
  Translations\ and Homebrew\ subfolders are copied as subfolders.
  Checks free space first and stops before copying anything if the card is too small (see -Systems and -ReserveMB).
  Adds new and newer files only. Deletes nothing unless -Prune is given, and then only on the card:
    - ux0:roms\<folder> that is not an enabled system's home (disabled systems, old names)
    - ROM files in ux0:roms\<system>\ and the N64 folder that are no longer in the library
  Folders and files holding saves are never pruned. PSP ISOs and PS1 games are never pruned (report only).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Sync-VitaRoms.ps1                       # all enabled systems
  powershell -ExecutionPolicy Bypass -File .\Sync-VitaRoms.ps1 -Systems psp,snes,gba  # only these
  powershell -ExecutionPolicy Bypass -File .\Sync-VitaRoms.ps1 -WhatIf               # show sizes and what would copy
  powershell -ExecutionPolicy Bypass -File .\Sync-VitaRoms.ps1 -Prune                # also remove stale card folders and files
#>
[CmdletBinding()]
param(
    [string]$Source,
    [string]$Card,
    [string[]]$Systems,
    [switch]$WhatIf,
    [switch]$Prune,
    [int]$ReserveMB = 512,      # free space kept on the card after copying (RetroArch, Adrenaline and the Vita need room to write)
    [switch]$NoTranscript
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'VitaCommon.ps1')
if (-not $Source) { $Source = $VitaLibrary }
# a launcher passes "psp,snes" as one string
if ($Systems) { $Systems = @($Systems | ForEach-Object { $_ -split '[,; ]+' } | Where-Object { $_ }) }

$c = Find-VitaCard $Card
if (-not (Test-Path -LiteralPath $Source)) { throw "Source not found: $Source" }
$log = if ($NoTranscript) { Join-Path $VitaWorkspace ('_logs\sync-vita-roms-{0:yyyy-MM-dd}.log' -f (Get-Date)) } else { Start-VitaLog 'sync-vita-roms' }
New-Item -ItemType Directory -Force -Path (Split-Path $log) | Out-Null
trap { Write-Host "ERROR: $_"; if (-not $NoTranscript) { Stop-Transcript | Out-Null }; break }

Format-VitaCardLine $c
"Source $Source"
"Log    $log"
if ($Systems) { "Only:  $($Systems -join ', ')" }
if ($WhatIf) { "WHATIF: nothing will be written" }

$known = @($VitaLayout.Systems.Slug) + @($VitaLayout.Psp.Slug, $VitaLayout.Ps1.Slug)
foreach ($s in $Systems) { if ($known -notcontains $s) { throw "Unknown system '$s'. Known: $($known -join ', ')" } }
$want = { param($slug, $enabled) $enabled -and ((-not $Systems) -or ($Systems -contains $slug)) }

# ---- installed apps (warn only; ROMs can be copied before the app is installed) ----
$apps = @{ RetroArch = 'RETROVITA'; DaedalusX64 = 'DEDALOX64'; Adrenaline = 'PSPEMUCFW' }
foreach ($k in $apps.Keys) {
    if (-not (Test-Path -LiteralPath (Join-Path $c.Root "app\$($apps[$k])"))) { Write-Warning "$k ($($apps[$k])) is not installed on the Vita yet; its games are copied but won't play until it is" }
}

# ---- plan: every copy job and how much it adds ----
$jobs = New-Object System.Collections.Generic.List[object]
foreach ($s in (Select-VitaSystems $Systems)) {
    $jobs.Add([pscustomobject]@{ Slug = $s.Slug; Player = $(if ($s.Core) { "RetroArch ($($s.Core))" } else { $s.Player })
        Src = Join-Path $Source $s.Slug; Dst = Join-Path $c.Root (Get-VitaSystemPath $s); Include = @(); Kind = 'roms' })
}
if (& $want $VitaLayout.Psp.Slug $VitaLayout.Psp.Enabled) {
    $jobs.Add([pscustomobject]@{ Slug = 'psp'; Player = 'Adrenaline (ISO)'; Src = Join-Path $Source $VitaLayout.Psp.Slug
        Dst = Join-Path $c.Root $VitaLayout.Paths.Iso; Include = @('*.iso','*.cso'); Kind = 'iso' })
}

# PS1: library .pbp -> pspemu\PSP\GAME\<game>\EBOOT.PBP (planned file by file)
$ps1Plan = @()
$ps1Src  = Join-Path $Source $VitaLayout.Ps1.Slug
$ps1Root = Join-Path $c.Root $VitaLayout.Paths.Ps1Root
if ((& $want $VitaLayout.Ps1.Slug $VitaLayout.Ps1.Enabled) -and (Test-Path -LiteralPath $ps1Src)) {
    foreach ($f in (Get-ChildItem -LiteralPath $ps1Src -Filter '*.pbp' -File -Recurse -Force)) {
        if (-not (Test-PopsPbp $f.FullName)) { Write-Warning "$($f.Name): not a PS1 EBOOT (PBP/PSISOIMG); skipped"; continue }
        $dir = Join-Path $ps1Root (Get-Ps1FolderName $f.BaseName)
        $dst = Join-Path $dir 'EBOOT.PBP'
        $cur = if (Test-Path -LiteralPath $dst) { Get-Item -LiteralPath $dst -Force }
        $need = (-not $cur) -or ($cur.Length -ne $f.Length) -or ($cur.LastWriteTimeUtc -lt $f.LastWriteTimeUtc.AddSeconds(-2))
        $ps1Plan += [pscustomobject]@{ Src = $f; Dir = $dir; Dst = $dst; Need = $need }
    }
}

$rows = @(foreach ($j in $jobs) {
    $p = Measure-VitaPending $j.Src $j.Dst $j.Include
    $all = Get-VitaSourceFiles $j.Src $j.Include
    [pscustomobject]@{ System = $j.Slug; 'Played with' = $j.Player; 'Library files' = $all.Count
        'Library MB' = [Math]::Round((($all | Measure-Object Length -Sum).Sum) / 1MB); 'To copy' = $p.Files; 'Copy MB' = [Math]::Round($p.Bytes / 1MB); Bytes = $p.Bytes }
})
$ps1Need = @($ps1Plan | Where-Object Need)
if ($ps1Plan.Count) {
    $rows += [pscustomobject]@{ System = 'psx'; 'Played with' = 'Adrenaline (POPS)'; 'Library files' = $ps1Plan.Count
        'Library MB' = [Math]::Round((($ps1Plan.Src | Measure-Object Length -Sum).Sum) / 1MB); 'To copy' = $ps1Need.Count
        'Copy MB' = [Math]::Round((($ps1Need.Src | Measure-Object Length -Sum).Sum) / 1MB); Bytes = [long](($ps1Need.Src | Measure-Object Length -Sum).Sum) }
}
$rows | Where-Object { $_.'Library files' -gt 0 } | Select-Object * -ExcludeProperty Bytes | Format-Table -AutoSize | Out-String -Width 200

# ---- space check: stop before writing anything if it won't fit ----
$needBytes = [long](($rows | Measure-Object Bytes -Sum).Sum)
$free = Get-VitaFree $c
$avail = $free - [long]$ReserveMB * 1MB
"To copy {0:N0} MB; free {1:N0} MB; keeping {2:N0} MB spare" -f ($needBytes/1MB), ($free/1MB), $ReserveMB
if ($needBytes -gt $avail) {
    $msg = ("Not enough space on the Vita: needs {0:N0} MB, {1:N0} MB available after the {2} MB reserve. " -f ($needBytes/1MB), ([Math]::Max([long]0,$avail)/1MB), $ReserveMB) +
           "Pick fewer systems (e.g. -Systems psp,snes), set Enabled = `$false for some in vita-layout.psd1, or move to a bigger card (SD2Vita)."
    if ($WhatIf) { Write-Warning $msg } else { throw $msg }
}

# ---- copy ----
$touched = New-Object System.Collections.Generic.List[string]
foreach ($j in $jobs) {
    if (-not (Test-Path -LiteralPath $j.Src)) { continue }
    if (-not $WhatIf) { New-Item -ItemType Directory -Force -Path $j.Dst | Out-Null }
    $files = if ($j.Include.Count) { $j.Include } else { @('*.*') }
    $extra = if ($j.Kind -eq 'iso') { @() } else { @('/E','/XD') + $VitaSkipDirs + @('/XF') + $VitaSkipFiles }
    Invoke-VitaRobo $j.Src $j.Dst $files $extra $log -List:$WhatIf
    $touched.Add($j.Dst)
}
foreach ($p in $ps1Plan) {
    if ($p.Need -and -not $WhatIf) {
        New-Item -ItemType Directory -Force -Path $p.Dir | Out-Null
        Copy-Item -LiteralPath $p.Src.FullName -Destination $p.Dst -Force
        (Get-Item -LiteralPath $p.Dst -Force).LastWriteTimeUtc = $p.Src.LastWriteTimeUtc
        "copied PS1 {0}" -f $p.Src.Name
    }
    $touched.Add($p.Dir)
}

# ---- stale: card ROM folders that are no longer an enabled system's home, and ROMs no longer in the library ----
$romRoot = Join-Path $c.Root $VitaLayout.Paths.Roms
$homes = @($VitaLayout.Systems | Where-Object { $_.Enabled -and -not $_.Path } | ForEach-Object { $_.Slug.ToLower() })
$staleDirs = @(if (Test-Path -LiteralPath $romRoot) { Get-ChildItem -LiteralPath $romRoot -Directory -Force | Where-Object { $homes -notcontains $_.Name.ToLower() } })
$staleFiles = @()
foreach ($j in ($jobs | Where-Object Kind -eq 'roms')) {
    if (-not (Test-Path -LiteralPath $j.Dst) -or -not (Test-Path -LiteralPath $j.Src)) { continue }
    $srcRel = @{}
    foreach ($f in (Get-VitaSourceFiles $j.Src @())) { $srcRel[$f.FullName.Substring($j.Src.TrimEnd('\','/').Length + 1).ToLower()] = 1 }
    foreach ($f in (Get-ChildItem -LiteralPath $j.Dst -File -Recurse -Force)) {
        if ($f.Extension -match $VitaSaveExt) { continue }
        $rel = $f.FullName.Substring($j.Dst.TrimEnd('\','/').Length + 1).ToLower()
        if (-not $srcRel.ContainsKey($rel)) { $staleFiles += $f }
    }
}
if ($staleDirs.Count -or $staleFiles.Count) {
    if ($Prune -and -not $WhatIf) {
        foreach ($d in $staleDirs) {
            $saves = @(Get-ChildItem -LiteralPath $d.FullName -File -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { $_.Extension -match $VitaSaveExt })
            if ($saves.Count) { Write-Warning ("kept {0}: holds {1} save file(s); move them, then re-run -Prune" -f $d.FullName, $saves.Count); continue }
            Write-Host "removing folder $($d.FullName)"; Remove-Item -LiteralPath $d.FullName -Recurse -Force
        }
        foreach ($f in $staleFiles) { Write-Host "removing $($f.FullName)"; Remove-Item -LiteralPath $f.FullName -Force }
    } else {
        if ($staleDirs.Count) { Write-Host ("Stale card folders (use -Prune to delete): {0}" -f (($staleDirs | ForEach-Object { $_.Name }) -join ', ')) }
        if ($staleFiles.Count) { Write-Host ("{0} card ROM file(s) no longer in the library (use -Prune to delete), e.g. {1}" -f $staleFiles.Count, $staleFiles[0].FullName) }
    }
}
# report-only: PSP ISOs and PS1 games on the card that aren't from the library (copied by hand, or removed from the library)
$isoDir = Join-Path $c.Root $VitaLayout.Paths.Iso
if (Test-Path -LiteralPath $isoDir) {
    $libIso = @(Get-VitaSourceFiles (Join-Path $Source $VitaLayout.Psp.Slug) @('*.iso','*.cso') | ForEach-Object { $_.Name.ToLower() })
    $extraIso = @(Get-ChildItem -LiteralPath $isoDir -File -Force | Where-Object { $libIso -notcontains $_.Name.ToLower() })
    if ($extraIso.Count) { "Not from the library, left in place: pspemu\ISO\{0}" -f (($extraIso.Name) -join ', pspemu\ISO\') }
}

# ---- normalise attributes on everything this run wrote to ----
if (-not $WhatIf) { foreach ($p in ($touched | Select-Object -Unique)) { Reset-VitaAttributes $p } }

""
"Done. On the Vita: in RetroArch, Main Menu > Load Content, or the playlists Sync-Vita writes. PSP/PS1 games: Adrenaline > Game > Memory Stick."
if (-not $NoTranscript) { Stop-Transcript | Out-Null }
