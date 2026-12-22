<#
.SYNOPSIS
  Copies PSP-playable ROMs and PSP ISOs from the OneDrive master library to the PSP microSD card,
  each system into the folder of the emulator that plays it.

.DESCRIPTION
  Routing comes from psp-layout.psd1 (one home per system):
    - Standalone emulator systems:  <Source>\<system>\  ->  <Card>:\PSP\GAME\<Emulator>\<rom folder>\
    - RetroArch systems:            <Source>\<system>\  ->  <Card>:\PSP\RETROARCH\DOWNLOADS\<system>\
    - PSP games:                    <Source>\psp\*.iso|*.cso  ->  <Card>:\ISO\
    - PS1 games:                    <Source>\psx\**\*.pbp  ->  <Card>:\PSP\GAME\<game name>\EBOOT.PBP
  Systems marked Split go into 0-9 / A..Z / # subfolders (the emulator's file browser shows at most 1024 entries).
  Translations\ and Homebrew\ subfolders are copied as subfolders.
  First installs/updates the standalone emulators (Sync-PspEmulators.ps1) unless -SkipEmulators.
  Adds new and newer files only. Deletes nothing unless -Prune is given, and then only on the card.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Sync-PspRoms.ps1             # auto-detect card, copy
  powershell -ExecutionPolicy Bypass -File .\Sync-PspRoms.ps1 -WhatIf     # list what would copy
  powershell -ExecutionPolicy Bypass -File .\Sync-PspRoms.ps1 -Prune      # also delete card ROM folders that are no longer a system's home
#>
[CmdletBinding()]
param(
    [string]$Source = 'C:\Gaming\RetroPie\roms',
    [string]$Card,
    [switch]$WhatIf,
    [Alias('RemoveUnsupported')][switch]$Prune,
    [switch]$SkipEmulators
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'PspCommon.ps1')

$c = Find-PspCard $Card
if (-not (Test-Path -LiteralPath $Source)) { throw "Source not found: $Source" }
$log = Start-PspLog 'sync-psp-roms'
trap { Write-Host "ERROR: $_"; Stop-Transcript | Out-Null; break }

$raDest  = Join-Path $c.Root 'PSP\RETROARCH\DOWNLOADS'
$isoDest = Join-Path $c.Root 'ISO'
"Card {0}  {1:N1} GB free of {2:N1} GB  ({3})" -f $c.Root, ($c.Volume.SizeRemaining/1GB), ($c.Volume.Size/1GB), $c.Volume.FileSystem
"Source $Source"
"Log    $log"
if ($WhatIf) { "WHATIF: nothing will be written" }

# ---- emulators first: their card folders are where most ROMs go ----
if (-not $SkipEmulators) {
    & (Join-Path $PSScriptRoot 'Sync-PspEmulators.ps1') -Card $c.Letter -WhatIf:$WhatIf -NoTranscript
}

$skipFiles = @('*.xml','*.txt','RCLONE_TEST','desktop.ini')
$skipDirs  = @('media','images','videos','manuals')

function Get-Bucket([string]$Name) {
    $ch = $Name.Substring(0,1).ToUpperInvariant()
    if ($ch -match '^[A-Z]$') { $ch } elseif ($ch -match '^[0-9]$') { '0-9' } else { '#' }
}

# ---- ROMs ----
$touched = New-Object System.Collections.Generic.HashSet[string]
foreach ($s in $PspLayout.Systems) {
    $src = Join-Path $Source $s.Slug
    $dst = Join-Path $c.Root $s.Path
    $label = if ($s.Player -eq 'RetroArch') { "RetroArch ($($s.Core))" } else { $s.Player }

    if ($s.Player -ne 'RetroArch') {
        $eboot = Join-Path $c.Root "PSP\GAME\$($s.Player)\EBOOT.PBP"
        if (-not $WhatIf -and -not (Test-Path -LiteralPath $eboot)) {
            Write-Warning ("{0}: {1} is not on the card; ROMs not copied" -f $s.Slug, $s.Player); continue
        }
        [void]$touched.Add((Join-Path $c.Root "PSP\GAME\$($s.Player)"))
    } else { [void]$touched.Add($raDest) }

    if (-not $WhatIf) { New-Item -ItemType Directory -Force -Path $dst | Out-Null }
    if (-not (Test-Path -LiteralPath $src)) { Write-Host ("{0,-16} -> {1,-22} (no source folder)" -f $s.Slug, $label); continue }
    Write-Host ("{0,-16} -> {1,-22} {2}" -f $s.Slug, $label, $s.Path)

    if ($s.Split) {
        # top-level ROMs into letter buckets; subfolders (Translations, Homebrew) copied as they are
        $files = @(Get-ChildItem -LiteralPath $src -File -Force | Where-Object {
            $n = $_.Name; -not ($skipFiles | Where-Object { $n -like $_ }) })
        foreach ($g in ($files | Group-Object { Get-Bucket $_.Name })) {
            $bdst = Join-Path $dst $g.Name
            $names = @($g.Group.Name)
            for ($i = 0; $i -lt $names.Count; $i += 40) {
                $chunk = $names[$i..([Math]::Min($i + 39, $names.Count - 1))]
                Invoke-PspRobo $src $bdst $chunk @() $log -List:$WhatIf
            }
        }
        foreach ($sub in (Get-ChildItem -LiteralPath $src -Directory -Force | Where-Object { $skipDirs -notcontains $_.Name.ToLower() })) {
            Invoke-PspRobo $sub.FullName (Join-Path $dst $sub.Name) @('*.*') (@('/E','/XD') + $skipDirs + @('/XF') + $skipFiles) $log -List:$WhatIf
        }
    } else {
        Invoke-PspRobo $src $dst @('*.*') (@('/E','/XD') + $skipDirs + @('/XF') + $skipFiles) $log -List:$WhatIf
    }
}

# ---- PSP ISOs ----
$pspSrc = Join-Path $Source 'psp'
if (-not $WhatIf) { New-Item -ItemType Directory -Force -Path $isoDest | Out-Null }
if (Test-Path -LiteralPath $pspSrc) {
    Write-Host ("{0,-16} -> {1,-22} {2}" -f 'psp', 'ARK-4 (XMB)', 'ISO')
    Invoke-PspRobo $pspSrc $isoDest @('*.iso','*.cso') @() $log -List:$WhatIf
}
[void]$touched.Add($isoDest)

# ---- PS1: library .pbp -> PSP\GAME\<game name>\EBOOT.PBP ----
function Test-PopsPbp([string]$Path) {
    # PS1 EBOOT = PBP header + DATA.PSAR starting PSISOIMG0000 (one disc) or PSTITLEIMG000000 (multi-disc)
    $fs = [IO.File]::OpenRead($Path)
    try {
        $br = New-Object IO.BinaryReader($fs)
        if ([Text.Encoding]::ASCII.GetString($br.ReadBytes(4)) -ne "`0PBP") { return $false }
        $fs.Position = 0x24; $psar = $br.ReadUInt32()
        $fs.Position = $psar
        $sig = [Text.Encoding]::ASCII.GetString($br.ReadBytes(12))
        return ($sig -eq 'PSISOIMG0000' -or $sig -eq 'PSTITLEIMG00')
    } finally { $fs.Dispose() }
}
$ps1Src  = Join-Path $Source $PspLayout.Ps1.Slug
$ps1Root = Join-Path $c.Root $PspLayout.Ps1.Root
$ps1Rows = @()
if (Test-Path -LiteralPath $ps1Src) {
    Write-Host ("{0,-16} -> {1,-22} {2}" -f 'psx', 'ARK-4 POPS (XMB)', "$($PspLayout.Ps1.Root)\<game>\EBOOT.PBP")
    foreach ($f in (Get-ChildItem -LiteralPath $ps1Src -Filter '*.pbp' -File -Recurse -Force)) {
        if (-not (Test-PopsPbp $f.FullName)) { Write-Warning "$($f.Name): not a PS1 EBOOT (PBP/PSISOIMG); skipped"; continue }
        $name = ($f.BaseName -replace '[\\/:*?"<>|%]', '' -replace '__SCE__', '').Trim(' .')
        if ($name.Length -gt 60) { $name = $name.Substring(0, 60).Trim(' .') }
        $dir = Join-Path $ps1Root $name
        $dst = Join-Path $dir 'EBOOT.PBP'
        $cur = if (Test-Path -LiteralPath $dst) { Get-Item -LiteralPath $dst -Force }
        $need = (-not $cur) -or ($cur.Length -ne $f.Length) -or ($cur.LastWriteTimeUtc -lt $f.LastWriteTimeUtc.AddSeconds(-2))
        if ($need -and -not $WhatIf) {
            New-Item -ItemType Directory -Force -Path $dir | Out-Null
            Copy-Item -LiteralPath $f.FullName -Destination $dst -Force
            (Get-Item -LiteralPath $dst -Force).LastWriteTimeUtc = $f.LastWriteTimeUtc
        }
        if (-not $WhatIf) { Reset-PspAttributes $dir }
        $ps1Rows += [pscustomobject]@{ Game = $name; MB = [Math]::Round($f.Length / 1MB); Action = $(if ($need) { 'copied' } else { 'up to date' }) }
    }
}

# ---- stale copies: ROM folders on the card that are no longer a system's home ----
$homes = @($PspLayout.Systems | ForEach-Object { (Join-Path $c.Root $_.Path).TrimEnd('\').ToLower() })
$stale = @()
if (Test-Path -LiteralPath $raDest) {
    $stale += @(Get-ChildItem -LiteralPath $raDest -Directory -Force | Where-Object { $homes -notcontains $_.FullName.TrimEnd('\').ToLower() })
}
$oldRoms = Join-Path $c.Root 'PSP\ROMS'
if (Test-Path -LiteralPath $oldRoms) { $stale += Get-Item -LiteralPath $oldRoms -Force }
if ($stale.Count) {
    if ($Prune -and -not $WhatIf) {
        foreach ($d in $stale) {
            # never prune a folder holding RetroArch saves written next to the ROMs
            # (-Include is ignored with -LiteralPath on Windows PowerShell 5.1, so filter by extension explicitly)
            $saves = @(Get-ChildItem -LiteralPath $d.FullName -File -Recurse -Force -ErrorAction SilentlyContinue |
                Where-Object { $_.Extension -match '^\.(srm|sav|rtc|state\d*|st\d)$' })
            if ($saves.Count) { Write-Warning ("kept {0}: holds {1} save file(s); move them, then re-run -Prune" -f $d.FullName, $saves.Count); continue }
            Write-Host "removing $($d.FullName)"; Remove-Item -LiteralPath $d.FullName -Recurse -Force
        }
    } else {
        Write-Host ("Stale on card, left in place (use -Prune to delete): {0}" -f (($stale | ForEach-Object { $_.FullName.Substring(3) }) -join ', '))
    }
}

# ---- leftovers from the old Explorer copy: frontend media and gamelists inside RetroArch ROM folders ----
if (Test-Path -LiteralPath $raDest) {
    $junk = @(Get-ChildItem -LiteralPath $raDest -Directory -Force | ForEach-Object {
        Get-ChildItem -LiteralPath $_.FullName -Force | Where-Object {
            ($_.PSIsContainer -and $skipDirs -contains $_.Name.ToLower()) -or (-not $_.PSIsContainer -and $_.Extension -eq '.xml') } })
    if ($junk.Count) {
        if ($Prune -and -not $WhatIf) {
            foreach ($j in $junk) { Remove-Item -LiteralPath $j.FullName -Recurse -Force }
            Write-Host "removed $($junk.Count) media folders / gamelist.xml files from PSP\RETROARCH\DOWNLOADS"
        } else {
            Write-Host "$($junk.Count) media folders / gamelist.xml files in PSP\RETROARCH\DOWNLOADS (use -Prune to delete)"
        }
    }
}

# ---- normalise attributes on everything this run wrote to ----
if (-not $WhatIf) {
    foreach ($p in $touched) { Reset-PspAttributes $p }
    foreach ($p in $touched) { Show-PspAttrReport $p }
}

# ---- summary ----
""
"{0,-16} {1,-22} {2,7} {3,9}  {4}" -f 'System','Played with','Files','MB','Card folder'
foreach ($s in $PspLayout.Systems) {
    $d = Join-Path $c.Root $s.Path
    $f = @(if (Test-Path -LiteralPath $d) { Get-ChildItem -LiteralPath $d -File -Recurse -Force })
    $label = if ($s.Player -eq 'RetroArch') { "RetroArch ($($s.Core))" } else { $s.Player }
    "{0,-16} {1,-22} {2,7} {3,9:N0}  {4}" -f $s.Slug, $label, $f.Count, (($f | Measure-Object Length -Sum).Sum/1MB), $s.Path
}
$i = @(if (Test-Path -LiteralPath $isoDest) { Get-ChildItem -LiteralPath $isoDest -File -Force })
"{0,-16} {1,-22} {2,7} {3,9:N0}  {4}" -f 'psp', 'ARK-4 (XMB)', $i.Count, (($i | Measure-Object Length -Sum).Sum/1MB), 'ISO'
"{0,-16} {1,-22} {2,7} {3,9:N0}  {4}" -f 'psx', 'ARK-4 POPS (XMB)', $ps1Rows.Count, (($ps1Rows | Measure-Object MB -Sum).Sum), "$($PspLayout.Ps1.Root)\<game>\EBOOT.PBP"
if ($ps1Rows.Count) { ""; $ps1Rows | Format-Table -AutoSize | Out-String -Width 200 }
""
"Done. Use Safely Remove before taking the card out, and power the PSP fully off before inserting it."
Stop-Transcript | Out-Null
