<#
.SYNOPSIS
  Read-only health check of the Vita's ux0:: installed apps, Adrenaline plugin line, PSP/PS1 games, N64 ROMs, free space.

.DESCRIPTION
  Checks, on ux0:
    - app\RETROVITA, app\PSPEMUCFW, app\DEDALOX64, app\VITASHELL installed; data\retroarch\assets present (RetroArch_data.7z extracted)
    - tai\config.txt (if on ux0:) has the Adrenaline kernel line under *KERNEL
    - pspemu\ISO\*.iso   ISO 9660 volume descriptor, PSP_GAME\PARAM.SFO readable; *.cso header
    - pspemu\PSP\GAME\<folder>\EBOOT.PBP  PBP header and PARAM.SFO readable
    - each enabled system's card folder: file count and size
  Anything Adrenaline would list as "Corrupted Data" is reported as a problem.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Test-VitaCard.ps1
#>
[CmdletBinding()]
param([string]$Card, [switch]$NoTranscript, [switch]$FailOnProblem)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'VitaCommon.ps1')
$c = Find-VitaCard $Card
if (-not $NoTranscript) { $null = Start-VitaLog 'test-vita-card' }

function Read-Sfo([byte[]]$b) {
    if ($b.Length -lt 20 -or [Text.Encoding]::ASCII.GetString($b, 0, 4) -ne "`0PSF") { return $null }
    $kt = [BitConverter]::ToUInt32($b, 8); $dt = [BitConverter]::ToUInt32($b, 12); $n = [BitConverter]::ToUInt32($b, 16)
    $d = @{}
    for ($i = 0; $i -lt $n; $i++) {
        $e = 20 + $i * 16
        $ko = [BitConverter]::ToUInt16($b, $e); $fmt = [BitConverter]::ToUInt16($b, $e + 2)
        $ln = [BitConverter]::ToUInt32($b, $e + 4); $do = [BitConverter]::ToUInt32($b, $e + 12)
        $kEnd = [Array]::IndexOf($b, [byte]0, [int]($kt + $ko))
        $k = [Text.Encoding]::ASCII.GetString($b, $kt + $ko, $kEnd - ($kt + $ko))
        if ($fmt -eq 0x404) { $d[$k] = [BitConverter]::ToUInt32($b, $dt + $do) }
        else { $d[$k] = [Text.Encoding]::UTF8.GetString($b, $dt + $do, $ln).TrimEnd([char]0) }
    }
    $d
}
function Read-Bytes([IO.FileStream]$fs, [long]$pos, [int]$len) {
    $buf = New-Object byte[] $len; $fs.Position = $pos
    $got = $fs.Read($buf, 0, $len)
    if ($got -lt $len) { throw "file ends early (wanted $len bytes at $pos, got $got)" }
    $buf
}
function Test-Pbp([string]$Path) {
    $fs = [IO.File]::OpenRead($Path)
    try {
        $h = Read-Bytes $fs 0 40
        if ([Text.Encoding]::ASCII.GetString($h, 0, 4) -ne "`0PBP") { return 'not a PBP file' }
        $o = 0..7 | ForEach-Object { [BitConverter]::ToUInt32($h, 8 + $_ * 4) }
        if ($o[1] -le $o[0]) { return 'PBP has no PARAM.SFO' }
        if ($o[7] -gt $fs.Length) { return 'PBP is truncated' }
        $s = Read-Sfo (Read-Bytes $fs $o[0] ($o[1] - $o[0]))
        if (-not $s) { return 'PARAM.SFO unreadable' }
        "OK|$($s['CATEGORY'])|$($s['TITLE'])"
    } catch { "error: $($_.Exception.Message)" } finally { $fs.Dispose() }
}
function Find-IsoEntry([IO.FileStream]$fs, [uint32]$lba, [uint32]$size, [string]$name) {
    $dir = Read-Bytes $fs ([long]$lba * 2048) $size
    $p = 0
    while ($p -lt $dir.Length) {
        $len = $dir[$p]
        if ($len -eq 0) { $p = ([Math]::Floor($p / 2048) + 1) * 2048; continue }
        $nl = $dir[$p + 32]
        $n = [Text.Encoding]::ASCII.GetString($dir, $p + 33, $nl) -replace ';1$', ''
        if ($n -ieq $name) { return @{ Lba = [BitConverter]::ToUInt32($dir, $p + 2); Size = [BitConverter]::ToUInt32($dir, $p + 10) } }
        $p += $len
    }
    $null
}
function Test-Iso([string]$Path) {
    $fs = [IO.File]::OpenRead($Path)
    try {
        $pvd = Read-Bytes $fs 0x8000 2048
        if ($pvd[0] -ne 1 -or [Text.Encoding]::ASCII.GetString($pvd, 1, 5) -ne 'CD001') { return 'no ISO 9660 volume descriptor (not a disc image, or damaged)' }
        $blocks = [BitConverter]::ToUInt32($pvd, 80)
        if ([long]$blocks * 2048 -gt $fs.Length) { return ("truncated: image says {0:N0} bytes, file is {1:N0}" -f ([long]$blocks * 2048), $fs.Length) }
        $rootLba = [BitConverter]::ToUInt32($pvd, 156 + 2); $rootSize = [BitConverter]::ToUInt32($pvd, 156 + 10)
        $pg = Find-IsoEntry $fs $rootLba $rootSize 'PSP_GAME'
        if (-not $pg) { return 'no PSP_GAME folder (not a PSP game image)' }
        $sf = Find-IsoEntry $fs $pg.Lba $pg.Size 'PARAM.SFO'
        if (-not $sf) { return 'PSP_GAME\PARAM.SFO missing' }
        $s = Read-Sfo (Read-Bytes $fs ([long]$sf.Lba * 2048) $sf.Size)
        if (-not $s) { return 'PSP_GAME\PARAM.SFO unreadable' }
        "OK|$($s['DISC_ID'])|$($s['TITLE'])"
    } catch { "error: $($_.Exception.Message)" } finally { $fs.Dispose() }
}

$rows = @()
function Add-Row([string]$Where, [string]$Result) { $script:rows += [pscustomobject]@{ Where = $Where; Result = $Result } }

# ---- apps ----
$apps = [ordered]@{ RETROVITA = 'RetroArch'; PSPEMUCFW = 'Adrenaline'; DEDALOX64 = 'DaedalusX64 (N64)'; VITASHELL = 'VitaShell' }
foreach ($id in $apps.Keys) {
    $ok = Test-Path -LiteralPath (Join-Path $c.Root "app\$id\eboot.bin")
    Add-Row "app\$id" $(if ($ok) { "OK|$($apps[$id]) installed" } else { "$($apps[$id]) not installed" })
}
$assets = Join-Path $c.Root (Join-Path $VitaLayout.Paths.RetroArch 'assets')
Add-Row "$($VitaLayout.Paths.RetroArch)\assets" $(if (Test-Path -LiteralPath $assets) { 'OK|RetroArch_data.7z extracted' } else { 'missing: extract RetroArch_data.7z to ux0:data\ (menus have no icons/fonts without it)' })

# ---- Adrenaline kernel plugin line (only visible if config.txt is on ux0:) ----
$cfg = Join-Path $c.Root 'tai\config.txt'
if (Test-Path -LiteralPath $cfg) {
    $lines = @(Get-Content -LiteralPath $cfg)
    $k = [Array]::FindIndex([string[]]$lines, [Predicate[string]]{ param($l) $l.Trim() -ieq '*KERNEL' })
    $a = [Array]::FindIndex([string[]]$lines, [Predicate[string]]{ param($l) $l.Trim() -ieq 'ux0:app/PSPEMUCFW/sce_module/adrenaline_kernel.skprx' })
    $r = if ($a -lt 0) { 'Adrenaline kernel line missing' } elseif ($k -lt 0 -or $a -lt $k) { 'Adrenaline line is not under *KERNEL' } else { 'OK|Adrenaline kernel plugin listed under *KERNEL' }
    Add-Row 'tai\config.txt' $r
} else {
    Add-Row 'tai\config.txt' 'OK|not on ux0: (Enso keeps it in ur0:tai, which USB mode does not show); not checked'
}

# ---- PSP ISOs ----
$isoRoot = Join-Path $c.Root $VitaLayout.Paths.Iso
foreach ($f in (Get-ChildItem -LiteralPath $isoRoot -Force -ErrorAction SilentlyContinue)) {
    $r = if ($f.PSIsContainer) { 'folder inside ISO\ (Adrenaline expects image files here)' }
         elseif ($f.Extension -ieq '.iso') { Test-Iso $f.FullName }
         elseif ($f.Extension -in '.cso', '.zso') {
             $fs = [IO.File]::OpenRead($f.FullName); try { $m = [Text.Encoding]::ASCII.GetString((Read-Bytes $fs 0 4)) } finally { $fs.Dispose() }
             if ($m -in 'CISO', 'ZISO') { "OK|compressed ($m), contents not checked" } else { "bad header '$m'" } }
         else { 'not a game image (Adrenaline ignores it or lists it as corrupted)' }
    Add-Row "$($VitaLayout.Paths.Iso)\$($f.Name)" $r
}

# ---- PSP/PS1 EBOOT folders ----
$gameRoot = Join-Path $c.Root $VitaLayout.Paths.Ps1Root
foreach ($d in (Get-ChildItem -LiteralPath $gameRoot -Force -ErrorAction SilentlyContinue)) {
    if (-not $d.PSIsContainer) { Add-Row "$($VitaLayout.Paths.Ps1Root)\$($d.Name)" 'stray file (not a game folder)'; continue }
    $eb = Join-Path $d.FullName 'EBOOT.PBP'
    $r = if (Test-Path -LiteralPath $eb) { Test-Pbp $eb } else { 'no EBOOT.PBP in folder' }
    Add-Row "$($VitaLayout.Paths.Ps1Root)\$($d.Name)" $r
}

$bad = @($rows | Where-Object { $_.Result -notlike 'OK|*' })
Format-VitaCardLine $c
"$($rows.Count) checks, $($bad.Count) problem(s)"
$rows | Select-Object Where, @{ n = 'Result'; e = { $_.Result -replace '^OK\|', 'OK  ' } } | Format-Table -AutoSize -Wrap | Out-String -Width 220

# ---- what's on the card per system ----
$sum = foreach ($s in $VitaLayout.Systems) {
    $d = Join-Path $c.Root (Get-VitaSystemPath $s)
    if (-not (Test-Path -LiteralPath $d)) { continue }
    $f = @(Get-ChildItem -LiteralPath $d -File -Recurse -Force)
    [pscustomobject]@{ System = $s.Slug; Files = $f.Count; MB = [Math]::Round((($f | Measure-Object Length -Sum).Sum) / 1MB); Folder = Get-VitaSystemPath $s }
}
if ($sum) { $sum | Format-Table -AutoSize | Out-String -Width 200 }

if ($bad.Count) { "PROBLEMS:"; $bad | ForEach-Object { "  {0}: {1}" -f $_.Where, $_.Result } }
if (-not $NoTranscript) { Stop-Transcript | Out-Null }
$gameBad = @($bad | Where-Object { $_.Where -like 'pspemu*' })
if ($FailOnProblem -and $gameBad.Count) { throw "$($gameBad.Count) game entr(ies) would show as Corrupted Data: $(($gameBad.Where) -join ', ')" }
