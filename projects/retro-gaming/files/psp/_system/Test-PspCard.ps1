<#
.SYNOPSIS
  Checks every game the PSP lists under Game > Memory Stick and reports anything the XMB would show as "Corrupted Data".

.DESCRIPTION
  Read-only. Checks, on the card:
    - PSP\GAME\<folder>\     EBOOT.PBP present, PBP header valid, PARAM.SFO readable (TITLE, CATEGORY)
    - ISO\*.iso              ISO 9660 volume descriptor, PSP_GAME\PARAM.SFO found and readable, UMD_DATA.BIN present
    - ISO\*.cso / *.zso      compressed-image header (contents not unpacked)
  Anything else in ISO\ or PSP\GAME\ (stray files, folders without EBOOT.PBP) is reported too.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Test-PspCard.ps1
#>
[CmdletBinding()]
param([string]$Card, [switch]$NoTranscript, [switch]$FailOnProblem)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'PspCommon.ps1')
$c = Find-PspCard $Card
if (-not $NoTranscript) { $null = Start-PspLog 'test-psp-card' }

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

# ISO 9660: find a name in a directory extent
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
        $umd = Find-IsoEntry $fs $rootLba $rootSize 'UMD_DATA.BIN'
        $pg  = Find-IsoEntry $fs $rootLba $rootSize 'PSP_GAME'
        if (-not $pg) { return 'no PSP_GAME folder (not a PSP game image)' }
        $sf  = Find-IsoEntry $fs $pg.Lba $pg.Size 'PARAM.SFO'
        if (-not $sf) { return 'PSP_GAME\PARAM.SFO missing' }
        $s = Read-Sfo (Read-Bytes $fs ([long]$sf.Lba * 2048) $sf.Size)
        if (-not $s) { return 'PSP_GAME\PARAM.SFO unreadable' }
        $note = if (-not $umd) { ' (no UMD_DATA.BIN)' } else { '' }
        "OK|$($s['DISC_ID'])|$($s['TITLE'])$note"
    } catch { "error: $($_.Exception.Message)" } finally { $fs.Dispose() }
}

$rows = @()
$gameRoot = Join-Path $c.Root 'PSP\GAME'
foreach ($d in (Get-ChildItem -LiteralPath $gameRoot -Force -ErrorAction SilentlyContinue)) {
    if (-not $d.PSIsContainer) { $rows += [pscustomobject]@{ Where = "PSP\GAME\$($d.Name)"; Result = 'stray file (not a game folder)' }; continue }
    $eb = Join-Path $d.FullName 'EBOOT.PBP'
    $r = if (Test-Path -LiteralPath $eb) { Test-Pbp $eb } else { 'no EBOOT.PBP in folder' }
    $rows += [pscustomobject]@{ Where = "PSP\GAME\$($d.Name)"; Result = $r }
}
$isoRoot = Join-Path $c.Root 'ISO'
foreach ($f in (Get-ChildItem -LiteralPath $isoRoot -Force -ErrorAction SilentlyContinue)) {
    $r = if ($f.PSIsContainer) { 'folder inside ISO\ (ARK expects image files here)' }
         elseif ($f.Extension -ieq '.iso') { Test-Iso $f.FullName }
         elseif ($f.Extension -in '.cso', '.zso', '.jso', '.dax') {
             $fs = [IO.File]::OpenRead($f.FullName); try { $m = [Text.Encoding]::ASCII.GetString((Read-Bytes $fs 0 4)) } finally { $fs.Dispose() }
             if ($m -in 'CISO', 'ZISO', 'JISO', 'DAX') { "OK|compressed ($m), contents not checked" } else { "bad header '$m'" } }
         else { 'not a game image (ARK ignores or lists it as corrupted)' }
    $rows += [pscustomobject]@{ Where = "ISO\$($f.Name)"; Result = $r }
}

$bad = @($rows | Where-Object { $_.Result -notlike 'OK|*' })
"Card $($c.Root): $($rows.Count) entries checked, $($bad.Count) problem(s)"
$rows | Select-Object Where, @{ n = 'Result'; e = { $_.Result -replace '^OK\|', 'OK  ' } } | Format-Table -AutoSize -Wrap | Out-String -Width 220
if ($bad.Count) {
    "PROBLEMS:"
    $bad | ForEach-Object { "  {0}: {1}" -f $_.Where, $_.Result }
}
if (-not $NoTranscript) { Stop-Transcript | Out-Null }
if ($FailOnProblem -and $bad.Count) { throw "$($bad.Count) entry(ies) would show as Corrupted Data: $(($bad.Where) -join ', ')" }
