# Shared helpers for the PS Vita card scripts. Dot-source: . "$PSScriptRoot\VitaCommon.ps1"
# Windows PowerShell 5.1 compatible (the launchers run powershell.exe).

$VitaWorkspace = Split-Path $PSScriptRoot -Parent          # ...\Gaming\Vita
$VitaLayout    = Import-PowerShellDataFile (Join-Path $PSScriptRoot 'vita-layout.psd1')
$VitaLibrary   = 'C:\Gaming\RetroPie\roms'
$VitaBiosLib   = 'C:\Gaming\RetroPie\RetroPieBIOS\BIOS'
# Overrides for testing against copies (set in the shell before running a script)
if ($env:VITA_LIBRARY) { $VitaLibrary = $env:VITA_LIBRARY }
if ($env:VITA_BIOSLIB) { $VitaBiosLib = $env:VITA_BIOSLIB }

# Files and folders never copied from the library (frontend metadata, sync markers)
$VitaSkipFiles = @('*.xml', '*.txt', 'RCLONE_TEST', 'desktop.ini')
$VitaSkipDirs  = @('media', 'images', 'videos', 'manuals')
# Save files RetroArch can write next to a ROM; folders holding these are never pruned
$VitaSaveExt   = '^\.(srm|sav|rtc|state\d*|st\d|auto|ldci|mcd|mcr)$'

# ux0: seen from Windows has app\ and data\ plus pspemu\ or user\ at its root.
function Test-VitaRoot([string]$Root) {
    (Test-Path -LiteralPath (Join-Path $Root 'app')) -and (Test-Path -LiteralPath (Join-Path $Root 'data')) -and
    ((Test-Path -LiteralPath (Join-Path $Root 'pspemu')) -or (Test-Path -LiteralPath (Join-Path $Root 'user')))
}

# -Card accepts a drive letter (E, E:, E:\) or a folder path (used for testing against a copy of the card).
function Find-VitaCard([string]$Card) {
    $root = $null
    if (-not $Card) {
        $found = @([IO.DriveInfo]::GetDrives() | Where-Object {
            $_.IsReady -and $_.RootDirectory.FullName -ne "$env:SystemDrive\" -and $_.DriveType -ne 'Network' -and (Test-VitaRoot $_.RootDirectory.FullName)
        })
        if ($found.Count -eq 0) { throw "No Vita card found. On the Vita open VitaShell and press START > 'USB connection' (or put the SD2Vita card in a reader), then run this again." }
        if ($found.Count -gt 1) { throw "Found $($found.Count) drives that look like ux0: ($(($found | ForEach-Object { $_.Name }) -join ', ')). Disconnect one, or re-run with -Card <letter>." }
        $root = $found[0].RootDirectory.FullName
    } elseif ($Card -match '^[A-Za-z]:?\\?$') {
        $root = "$($Card.Substring(0,1).ToUpper()):\"
    } else {
        $root = (Resolve-Path -LiteralPath $Card).ProviderPath
        if (-not $root.EndsWith([IO.Path]::DirectorySeparatorChar)) { $root += [IO.Path]::DirectorySeparatorChar }
    }
    if (-not (Test-Path -LiteralPath $root)) { throw "$root does not exist." }
    if (-not (Test-VitaRoot $root)) { throw "$root has no app\ and data\ folders; is this ux0: of the Vita?" }
    $drive = New-Object IO.DriveInfo($root)
    $fs = $drive.DriveFormat
    if ($root.Length -le 3 -and $fs -notin @('exFAT', 'FAT32')) { throw "$root is $fs; expected exFAT or FAT32 (Vita memory card or SD2Vita)." }
    $letter = if ($root.Length -le 3) { $root.Substring(0,1) } else { $root }
    [pscustomobject]@{ Letter = $letter; Root = $root; Drive = $drive; FileSystem = $fs }
}

function Get-VitaFree($c) { (New-Object IO.DriveInfo($c.Root)).AvailableFreeSpace }

function Format-VitaCardLine($c) {
    $d = New-Object IO.DriveInfo($c.Root)
    "Vita card {0}  {1:N2} GB free of {2:N2} GB  ({3})" -f $c.Root, ($d.AvailableFreeSpace/1GB), ($d.TotalSize/1GB), $d.DriveFormat
}

$VitaLogKeepDays = 90      # _logs files older than this are deleted when any script starts

function Start-VitaLog([string]$Name) {
    $logDir = Join-Path $VitaWorkspace '_logs'
    New-Item -ItemType Directory -Force -Path $logDir | Out-Null
    Get-ChildItem -LiteralPath $logDir -File -Filter '*.log' -ErrorAction SilentlyContinue |
        Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-$VitaLogKeepDays) } |
        Remove-Item -Force -ErrorAction SilentlyContinue
    $stamp = '{0:yyyy-MM-dd}' -f (Get-Date)
    Start-Transcript -Path (Join-Path $logDir "$Name-console-$stamp.log") -Append | Out-Null
    Join-Path $logDir "$Name-$stamp.log"
}

function Invoke-VitaRobo([string]$From, [string]$To, [string[]]$Files, [string[]]$Extra, [string]$Log, [switch]$List) {
    $ra = @($From, $To) + $Files + $Extra + @('/XO','/FFT','/COPY:DT','/DCOPY:T','/R:2','/W:2','/NP','/NDL','/MT:4',"/LOG+:$Log",'/TEE')
    if ($List) { $ra += '/L' }
    & robocopy.exe @ra | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "robocopy failed ($LASTEXITCODE) for $From" }
}

# Library files a system would copy (same filters as the robocopy calls)
function Get-VitaSourceFiles([string]$Src, [string[]]$Include) {
    if (-not (Test-Path -LiteralPath $Src)) { return @() }
    $sep = [IO.Path]::DirectorySeparatorChar
    @(Get-ChildItem -LiteralPath $Src -File -Recurse -Force | Where-Object {
        $f = $_
        $rel = $f.FullName.Substring($Src.TrimEnd($sep).Length + 1)
        $dirs = @($rel.Split($sep) | Select-Object -SkipLast 1)
        -not ($VitaSkipFiles | Where-Object { $f.Name -like $_ }) -and
        -not ($dirs | Where-Object { $VitaSkipDirs -contains $_.ToLower() }) -and
        ((-not $Include) -or ($Include | Where-Object { $f.Name -like $_ }))
    })
}

# Bytes still to copy: files missing on the card, or different size, or newer in the library
function Measure-VitaPending([string]$Src, [string]$Dst, [string[]]$Include) {
    $sep = [IO.Path]::DirectorySeparatorChar
    $n = 0; $bytes = [long]0
    foreach ($f in (Get-VitaSourceFiles $Src $Include)) {
        $rel = $f.FullName.Substring($Src.TrimEnd($sep).Length + 1)
        $t = Join-Path $Dst $rel
        if (Test-Path -LiteralPath $t) {
            $ti = Get-Item -LiteralPath $t -Force
            if ($ti.Length -eq $f.Length -and $ti.LastWriteTimeUtc -ge $f.LastWriteTimeUtc.AddSeconds(-2)) { continue }
        }
        $n++; $bytes += $f.Length
    }
    [pscustomobject]@{ Files = $n; Bytes = $bytes }
}

# Folders: plain directories. Files: drop ReadOnly/Hidden/System (OneDrive and Explorer copies carry them; the PSP side of Adrenaline hides ReadOnly folders).
function Reset-VitaAttributes([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) { return }
    $dirs = @(Get-Item -LiteralPath $Path -Force) + @(Get-ChildItem -LiteralPath $Path -Directory -Recurse -Force)
    foreach ($d in $dirs) { if ($d.Attributes -ne [IO.FileAttributes]::Directory) { $d.Attributes = [IO.FileAttributes]::Normal } }
    Get-ChildItem -LiteralPath $Path -File -Recurse -Force |
        Where-Object { $_.Attributes -band ([IO.FileAttributes]'ReadOnly,Hidden,System') } |
        ForEach-Object { $_.Attributes = [IO.FileAttributes]::Archive }
}

# Card folder for a layout system entry
function Get-VitaSystemPath($s) {
    if ($s.Path) { return $s.Path }
    Join-Path $VitaLayout.Paths.Roms $s.Slug
}

# Layout systems to act on: enabled ones, optionally narrowed by -Systems
function Select-VitaSystems([string[]]$Systems) {
    @($VitaLayout.Systems | Where-Object { $_.Enabled -and ((-not $Systems) -or ($Systems -contains $_.Slug)) })
}

# PS1 EBOOT = PBP header + DATA.PSAR starting PSISOIMG0000 (one disc) or PSTITLEIMG000000 (multi-disc)
function Test-PopsPbp([string]$Path) {
    $fs = [IO.File]::OpenRead($Path)
    try {
        $br = New-Object IO.BinaryReader($fs)
        if ([Text.Encoding]::ASCII.GetString($br.ReadBytes(4)) -ne "`0PBP") { return $false }
        $fs.Position = 0x24; $psar = $br.ReadUInt32()
        if ($psar -ge $fs.Length) { return $false }
        $fs.Position = $psar
        $sig = [Text.Encoding]::ASCII.GetString($br.ReadBytes(12))
        return ($sig -eq 'PSISOIMG0000' -or $sig -eq 'PSTITLEIMG00')
    } finally { $fs.Dispose() }
}

# Folder name a PS1 .pbp gets under pspemu\PSP\GAME (same rule as the PSP scripts)
function Get-Ps1FolderName([string]$BaseName) {
    $name = ($BaseName -replace '[\\/:*?"<>|%]', '' -replace '__SCE__', '').Trim(' .')
    if ($name.Length -gt 60) { $name = $name.Substring(0, 60).Trim(' .') }
    $name
}
