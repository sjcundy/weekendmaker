#Requires -Version 5.1
<#
.SYNOPSIS
    Creates a RetroPie-compatible ROM staging tree on Windows.

.DESCRIPTION
    Folder names match RetroPie-Setup platforms.cfg exactly, so the staged tree
    copies 1:1 to \\retropie\roms\ over Samba with no remapping.

    NOTE: On the Pi itself, do NOT hand-create system folders. Install the
    emulator via RetroPie-Setup and it creates and registers the folder.
    EmulationStation ignores folders it does not know about, and hides systems
    whose folder is empty.

.PARAMETER Root
    Destination root for the staging tree, e.g. D:\ROMs

.PARAMETER Set
    All     - all 85 platforms defined in platforms.cfg
    Common  - the 40 systems typically installed on a Pi build (default)

.PARAMETER WriteExtensionNotes
    Drops _accepted-extensions.txt into each folder listing the extensions
    RetroPie will scan for in that system.

.PARAMETER PassThru
    Emits the created DirectoryInfo objects.

.EXAMPLE
    .\New-RetroPieRomTree-2026-09-15-v0.ps1 -Root D:\ROMs

.EXAMPLE
    .\New-RetroPieRomTree-2026-09-15-v0.ps1 -Root D:\ROMs -Set All -WriteExtensionNotes
#>

[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string]$Root,

    [ValidateSet('All', 'Common')]
    [string]$Set = 'Common',

    [switch]$WriteExtensionNotes,

    [switch]$PassThru
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Platform short name -> accepted ROM extensions.
# Source: https://raw.githubusercontent.com/RetroPie/RetroPie-Setup/master/platforms.cfg
$Platforms = [ordered]@{
    '3do'              = '.chd .cue .iso .zip'
    'ags'              = '.exe'
    'amiga'            = '.adf .adz .chd .cue .dms .hdf .hdz .ipf .lha .m3u .sh .uae .zip'
    'amstradcpc'       = '.cdt .cpc .cpr .dsk .m3u .tap .zip'
    'apple2'           = '.po .dsk .nib'
    'arcade'           = '.7z .cue .fba .iso .zip'
    'arcadia'          = '.bin .zip'
    'atari2600'        = '.7z .a26 .bin .rom .zip .gz'
    'atari5200'        = '.7z .a52 .bin .car .zip'
    'atari7800'        = '.7z .a78 .bin .zip'
    'atari800'         = '.7z .atr .atr.gz .atx .bas .bin .car .cas .com .dcm .rom .xex .xfd .xfd.gz .zip'
    'atarijaguar'      = '.j64 .jag .zip'
    'atarilynx'        = '.7z .lnx .zip'
    'atarist'          = '.st .stx .img .m3u .rom .raw .ipf .ctr .zip'
    'c64'              = '.cmd .crt .d64 .d71 .d80 .d81 .g64 .prg .m3u .t64 .tap .x64 .zip .vsf'
    'channelf'         = '.bin .rom .zip .7z'
    'coco'             = '.bin .cas .wav .bas .asc .dmk .jvc .os9 .dsk .vdk .rom .ccc .sna'
    'coleco'           = '.bin .col .rom .zip'
    'crvision'         = '.rom .zip'
    'daphne'           = '.daphne .ogv'
    'dragon32'         = '.bin .cas .wav .bas .asc .dmk .jvc .os9 .dsk .vdk .rom .ccc .sna'
    'dreamcast'        = '.cdi .chd .cue .gdi .sh .zip .m3u'
    'enterprise'       = '.img .dsk .tap .dtf .wav .bas .com .trn .128'
    'fba'              = '.7z .cue .fba .iso .zip'
    'fds'              = '.7z .nes .fds .zip'
    'fm7'              = '.d77 .t77 .d88 .2d'
    'gameandwatch'     = '.mgw'
    'gamegear'         = '.7z .gg .bin .sms .zip'
    'gb'               = '.7z .gb .zip'
    'gba'              = '.7z .gba .zip'
    'gbc'              = '.7z .gbc .zip'
    'gc'               = '.ciso .gcm .gcz .iso .rvz .m3u'
    'intellivision'    = '.7z .bin .int .itv .rom .zip'
    'love'             = '.love'
    'macintosh'        = '.txt .dsk'
    'mame'             = '.zip .7z'
    'mame-advmame'     = '.zip'
    'mame-libretro'    = '.zip'
    'mame-mame4all'    = '.zip'
    'mastersystem'     = '.7z .sms .bin .zip'
    'megadrive'        = '.7z .smd .bin .gen .md .sg .zip'
    'moto'             = '.fd .k7 .m5 .m7 .rom .sap'
    'msx'              = '.cas .rom .mx1 .mx2 .col .dsk .zip .m3u'
    'n64'              = '.z64 .n64 .v64 .zip'
    'nds'              = '.nds .zip'
    'neogeo'           = '.7z .chd .cue .fba .iso .zip'
    'nes'              = '.7z .nes .zip'
    'ngp'              = '.7z .ngp .zip'
    'ngpc'             = '.7z .ngc .zip'
    'np2pi'            = '.d88 .d98 .88d .98d .fdi .xdf .hdm .dup .2hd .tfd .hdi .thd .nhd .hdd'
    'oric'             = '.dsk .tap'
    'pc'               = '.bat .com .conf .cue .dosz .exe .ins .ima .img .iso .m3u .m3u8 .sh .vhd .zip'
    'pc88'             = '.d88 .cmt .m3u .t88'
    'pc98'             = '.2hd .88d .98d .cmd .d88 .d98 .dup .fdi .fdd .hdd .hdi .hdm .nhd .thd .tfd .xdf .zip'
    'pcengine'         = '.7z .pce .ccd .chd .cue .zip'
    'pcfx'             = '.pce .ccd .cue .iso .chd'
    'pico8'            = '.p8 .png .zip'
    'pokemini'         = '.min .zip'
    'ports'            = '.sh'
    'ps2'              = '.iso .img .bin .mdf .z .z2 .bz2 .dump .cso .chd .ima .gz'
    'psp'              = '.chd .iso .pbp .cso'
    'psx'              = '.cue .cbn .chd .img .iso .m3u .mdf .pbp .toc .z .znx'
    'samcoupe'         = '.dsk .mgt .sbt .sad'
    'saturn'           = '.chd .cue .m3u .mdf .zip'
    'scummvm'          = '.sh .svm'
    'sega32x'          = '.7z .32x .smd .bin .md .zip'
    'segacd'           = '.iso .cue .chd .m3u'
    'sg-1000'          = '.7z .sg .bin .zip'
    'snes'             = '.7z .bin .bs .smc .sfc .fig .swc .mgd .zip'
    'solarus'          = '.solarus .zip'
    'ti99'             = '.ctg'
    'tic80'            = '.tic .zip'
    'trs-80'           = '.dsk'
    'tvc'              = '.img .dsk .cas .tvcwav'
    'vectrex'          = '.7z .vec .gam .bin .zip'
    'videopac'         = '.7z .bin .zip'
    'virtualboy'       = '.7z .vb .zip'
    'wii'              = '.ciso .gcm .gcz .iso .rvz .wad .wbfs .m3u'
    'wonderswan'       = '.7z .ws .zip'
    'wonderswancolor'  = '.7z .wsc .zip'
    'x1'               = '.dx1 .zip .2d .2hd .tfd .d88 .88d .hdm .xdf .dup .cmd'
    'x68000'           = '.dim .hdf .hdm .2hd .d88 .m3u .xdf'
    'zmachine'         = '.dat .zip .z1 .z2 .z3 .z4 .z5 .z6 .z7 .z8'
    'zx81'             = '.7z .p .tzx .t81 .zip'
    'zxspectrum'       = '.7z .sh .sna .szx .z80 .tap .tzx .gz .udi .mgt .img .trd .scl .dsk .zip .rzx'
}

# Systems most builds actually install. Trim or extend to taste.
$Common = @(
    'arcade', 'atari2600', 'atari5200', 'atari7800', 'atarilynx', 'c64',
    'coleco', 'dreamcast', 'fba', 'fds', 'gamegear', 'gb', 'gba', 'gbc',
    'intellivision', 'mame-libretro', 'mastersystem', 'megadrive', 'msx',
    'n64', 'neogeo', 'nes', 'ngp', 'ngpc', 'pcengine', 'ports', 'psp',
    'psx', 'saturn', 'scummvm', 'sega32x', 'segacd', 'sg-1000', 'snes',
    'vectrex', 'videopac', 'virtualboy', 'wonderswan', 'wonderswancolor',
    'zxspectrum'
)

$targets = if ($Set -eq 'Common') { $Common } else { @($Platforms.Keys) }

$rootPath = [System.IO.Path]::GetFullPath($Root)
if (-not (Test-Path -LiteralPath $rootPath)) {
    if ($PSCmdlet.ShouldProcess($rootPath, 'Create root directory')) {
        [void](New-Item -Path $rootPath -ItemType Directory -Force)
    }
}

$created = 0
$existing = 0
$results = [System.Collections.Generic.List[object]]::new()

foreach ($system in $targets) {
    if (-not $Platforms.Contains($system)) {
        Write-Warning "Unknown platform '$system' - skipped."
        continue
    }

    $path = Join-Path -Path $rootPath -ChildPath $system

    if (Test-Path -LiteralPath $path) {
        $existing++
        $dir = Get-Item -LiteralPath $path
    }
    else {
        if ($PSCmdlet.ShouldProcess($path, 'Create directory')) {
            $dir = New-Item -Path $path -ItemType Directory
            $created++
        }
        else { continue }
    }

    if ($WriteExtensionNotes) {
        $notePath = Join-Path -Path $path -ChildPath '_accepted-extensions.txt'
        $noteBody = @(
            "RetroPie system : $system"
            "Target path     : ~/RetroPie/roms/$system"
            "Extensions      : $($Platforms[$system])"
            ""
            "Leave single-file ROMs zipped - most libretro cores read .zip directly."
            "Never unzip or rename arcade/MAME/Neo Geo sets; the zip name is the romset ID."
            "Disc images: convert to .chd; multi-disc titles get an .m3u listing the discs."
        ) -join [Environment]::NewLine

        if ($PSCmdlet.ShouldProcess($notePath, 'Write extension note')) {
            Set-Content -LiteralPath $notePath -Value $noteBody -Encoding UTF8
        }
    }

    $results.Add([pscustomobject]@{
        System     = $system
        Path       = $dir.FullName
        Extensions = $Platforms[$system]
    })
}

Write-Host ""
Write-Host "Root      : $rootPath"
Write-Host "Set       : $Set"
Write-Host "Created   : $created"
Write-Host "Existing  : $existing"
Write-Host "Total     : $($results.Count)"
Write-Host ""
Write-Host "Copy to the Pi with:"
Write-Host "  robocopy `"$rootPath`" `"\\retropie\roms`" /E /XO /R:2 /W:2"
Write-Host ""

if ($PassThru) { $results }
