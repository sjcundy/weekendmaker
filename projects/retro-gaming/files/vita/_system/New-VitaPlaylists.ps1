<#
.SYNOPSIS
  Writes a RetroArch playlist for each RetroArch system on the Vita, with the core from vita-layout.psd1 preset.

.DESCRIPTION
  For every enabled RetroArch system that has games in ux0:roms\<system>\, writes
  ux0:data\retroarch\playlists\<Db>.lpl listing those games, labelled by filename (the library uses No-Intro names,
  which is what RetroArch's thumbnail server uses). The playlist's default core is set, so games launch without
  asking which core to use. Saves nothing else and touches no ROMs.
  Re-run after adding or removing games (Sync-Vita.cmd runs it every time).
  A playlist is only rewritten when its contents changed. Playlists for systems with no games are left alone.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\New-VitaPlaylists.ps1
  powershell -ExecutionPolicy Bypass -File .\New-VitaPlaylists.ps1 -WhatIf
#>
[CmdletBinding()]
param(
    [string]$Card,
    [string[]]$Systems,
    [switch]$WhatIf
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'VitaCommon.ps1')
if ($Systems) { $Systems = @($Systems | ForEach-Object { $_ -split '[,; ]+' } | Where-Object { $_ }) }

$c = Find-VitaCard $Card
$plDir = Join-Path $c.Root $VitaLayout.Paths.Playlists
$utf8 = New-Object Text.UTF8Encoding($false)
$skipExt = '^\.(srm|sav|rtc|state\d*|st\d|auto|ldci|xml|txt|png|jpg|cfg|opt)$'

function ConvertTo-JsonString([string]$s) {
    $sb = New-Object Text.StringBuilder
    foreach ($ch in $s.ToCharArray()) {
        switch ($ch) {
            '"'  { [void]$sb.Append('\"') }
            '\'  { [void]$sb.Append('\\') }
            "`n" { [void]$sb.Append('\n') }
            "`r" { [void]$sb.Append('\r') }
            "`t" { [void]$sb.Append('\t') }
            default { if ([int]$ch -lt 32) { [void]$sb.Append(('\u{0:x4}' -f [int]$ch)) } else { [void]$sb.Append($ch) } }
        }
    }
    '"' + $sb.ToString() + '"'
}

$rows = @()
foreach ($s in (Select-VitaSystems $Systems | Where-Object { $_.Player -eq 'RetroArch' })) {
    $dir = Join-Path $c.Root (Get-VitaSystemPath $s)
    if (-not (Test-Path -LiteralPath $dir)) { continue }
    $bios = @($s.Bios | ForEach-Object { (Split-Path $_ -Leaf).ToLower() })
    $games = @(Get-ChildItem -LiteralPath $dir -File -Recurse -Force | Where-Object {
        $_.Extension -notmatch $skipExt -and $bios -notcontains $_.Name.ToLower() } | Sort-Object { $_.BaseName })
    if (-not $games.Count) { continue }

    $core = $VitaLayout.CorePath -f $s.Core
    $dbName = "$($s.Db).lpl"
    $items = foreach ($g in $games) {
        $rel = $g.FullName.Substring($c.Root.Length).Replace('\', '/')
        $vitaPath = 'ux0:/' + $rel.TrimStart('/')
        "    {`n" +
        "      `"path`": $(ConvertTo-JsonString $vitaPath),`n" +
        "      `"label`": $(ConvertTo-JsonString $g.BaseName),`n" +
        "      `"core_path`": `"DETECT`",`n" +
        "      `"core_name`": `"DETECT`",`n" +
        "      `"crc32`": `"`",`n" +
        "      `"db_name`": $(ConvertTo-JsonString $dbName)`n" +
        "    }"
    }
    $json = "{`n" +
        "  `"version`": `"1.5`",`n" +
        "  `"default_core_path`": $(ConvertTo-JsonString $core),`n" +
        "  `"default_core_name`": $(ConvertTo-JsonString $s.CoreName),`n" +
        "  `"label_display_mode`": 0,`n" +
        "  `"right_thumbnail_mode`": 0,`n" +
        "  `"left_thumbnail_mode`": 0,`n" +
        "  `"thumbnail_match_mode`": 0,`n" +
        "  `"sort_mode`": 0,`n" +
        "  `"items`": [`n" + ($items -join ",`n") + "`n  ]`n}`n"

    $file = Join-Path $plDir $dbName
    $old = if (Test-Path -LiteralPath $file) { [IO.File]::ReadAllText($file, $utf8) }
    $state = if ($old -eq $json) { 'up to date' } elseif ($old) { 'updated' } else { 'new' }
    if ($state -ne 'up to date' -and -not $WhatIf) {
        New-Item -ItemType Directory -Force -Path $plDir | Out-Null
        [IO.File]::WriteAllText($file, $json, $utf8)
    }
    $rows += [pscustomobject]@{ System = $s.Slug; Games = $games.Count; Core = $s.Core; Playlist = $dbName; State = $state }
}
if ($WhatIf) { "WHATIF: nothing written" }
$rows | Format-Table -AutoSize | Out-String -Width 200
"Playlists: $plDir"
