<#
.SYNOPSIS
  Merge the Pi's ES-DE export gamelists into the local Windows ES-DE gamelists.

.DESCRIPTION
  Metadata (name, description, rating, dates, developer, publisher, genre, players) comes from the Pi export in
  OneDrive Gaming\ES-DE\gamelists, which is Pi-owned and only read here. Local play data is kept: playcount,
  lastplayed, playtime, favorite, hidden, completed, broken, altemulator, and the top-level
  <alternativeEmulator> block. Local entries the Pi does not list (folders, games without Pi metadata) are kept.

  A system is merged only when its Pi gamelist is newer than its last merge (.merged-from-pi stamp next to the
  local gamelist), or with -Force. The previous local file is kept as gamelist.xml.bak (one generation).
  ES-DE must be closed: it rewrites gamelists on exit. Log: %USERPROFILE%\ES-DE\logs\Merge-EsdeGamelists.log.

.PARAMETER DryRun
  Report what would change; write nothing.
.PARAMETER Force
  Merge every system, ignoring stamps.
.PARAMETER Register
  Register the scheduled task "ES-DE gamelist merge from Pi" (at logon, and daily 07:30 after the Pi's nightly
  export has synced; a missed run starts when the laptop is next on). Run once.

.EXAMPLE
  .\Merge-EsdeGamelists.ps1 -DryRun
#>
[CmdletBinding()]
param(
    [string]$PiExport = (Join-Path $env:USERPROFILE 'OneDrive\Gaming\ES-DE\gamelists'),
    [string]$Local    = (Join-Path $env:USERPROFILE 'ES-DE\gamelists'),
    [switch]$DryRun,
    [switch]$Force,
    [switch]$Register
)
$ErrorActionPreference = 'Stop'
$LocalFields = 'playcount','lastplayed','playtime','favorite','hidden','completed','broken','altemulator'  # kidgame is scraper metadata: the Pi's value wins
$TaskName = 'ES-DE gamelist merge from Pi'

if ($Register) {
    $action   = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$PSCommandPath`""
    $triggers = @((New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME), (New-ScheduledTaskTrigger -Daily -At '07:30'))
    $settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 30)
    Register-ScheduledTask -TaskName $TaskName -Action $action -Trigger $triggers -Settings $settings `
        -Description 'Merge Pi ES-DE export metadata into local ES-DE gamelists (Gaming\_system\windows).' -Force | Out-Null
    Write-Output "Registered scheduled task '$TaskName'."
    return
}

$logDir = Join-Path (Split-Path $Local -Parent) 'logs'
if (-not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir | Out-Null }
$logFile = Join-Path $logDir 'Merge-EsdeGamelists.log'
function Log([string]$msg) {
    $line = '{0} {1}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $msg
    Write-Output $line
    if (-not $DryRun) { Add-Content -Path $logFile -Value $line -Encoding UTF8 }
}

# Note: PowerShell XML returns a child element for .Name when one exists (<game><name>), so tag names use LocalName.
# ES-DE gamelists can hold two top-level elements (<alternativeEmulator>, <gameList>), so wrap before parsing.
function Read-Gamelist([string]$path) {
    $text = [IO.File]::ReadAllText($path)
    $text = [regex]::Replace($text, '^\s*(\xEF\xBB\xBF|\uFEFF)?\s*<\?xml[^>]*\?>', '')
    $doc = New-Object System.Xml.XmlDocument
    $doc.LoadXml("<root>$text</root>")
    return $doc
}
function Key($node) {
    $p = $node.SelectSingleNode('path')
    if ($null -eq $p) { return $null }
    return $node.LocalName + '|' + $p.InnerText.Trim().Replace('\', '/')
}
function Entries($list) {
    if ($null -eq $list) { return @() }
    return @($list.ChildNodes | Where-Object { $_.NodeType -eq 'Element' -and ($_.LocalName -eq 'game' -or $_.LocalName -eq 'folder') })
}

if (Get-Process -Name 'ES-DE' -ErrorAction SilentlyContinue) {
    Log 'ES-DE is running; nothing merged. Close ES-DE and run again (the scheduled task retries at its next trigger).'
    exit 1
}
if (-not (Test-Path $PiExport)) { Log "Pi export not found: $PiExport"; exit 1 }

$utf8 = New-Object System.Text.UTF8Encoding($false)
$merged = 0; $skipped = 0; $failed = 0
foreach ($dir in Get-ChildItem -Path $PiExport -Directory | Sort-Object Name) {
    $system  = $dir.Name
    $piFile  = Join-Path $dir.FullName 'gamelist.xml'
    if (-not (Test-Path $piFile)) { continue }
    $locDir  = Join-Path $Local $system
    $locFile = Join-Path $locDir 'gamelist.xml'
    $stamp   = Join-Path $locDir '.merged-from-pi'
    if (-not $Force -and (Test-Path $stamp) -and (Test-Path $locFile) -and
        (Get-Item -Force $piFile).LastWriteTimeUtc -le (Get-Item -Force $stamp).LastWriteTimeUtc) { $skipped++; continue }

    try {
        $pi     = Read-Gamelist $piFile
        $piList = $pi.SelectSingleNode('/root/gameList')
        if ($null -eq $piList) { throw 'Pi gamelist has no <gameList>' }
        $alt = $pi.SelectSingleNode('/root/alternativeEmulator')

        $localEntries = @(); $locAlt = $null
        if (Test-Path $locFile) {
            $loc = Read-Gamelist $locFile
            $localEntries = Entries ($loc.SelectSingleNode('/root/gameList'))
            $locAlt = $loc.SelectSingleNode('/root/alternativeEmulator')
        }
        $index = @{}
        foreach ($e in $localEntries) { $k = Key $e; if ($k) { $index[$k] = $e } }

        $kept = 0; $used = @{}
        foreach ($g in (Entries $piList)) {
            $k = Key $g
            if (-not $k -or -not $index.ContainsKey($k)) { continue }
            $used[$k] = $true
            $l = $index[$k]
            foreach ($f in $LocalFields) {
                foreach ($n in @($g.SelectNodes($f))) { [void]$g.RemoveChild($n) }
                foreach ($n in @($l.SelectNodes($f))) { [void]$g.AppendChild($pi.ImportNode($n, $true)); $kept++ }
            }
        }
        $localOnly = 0
        foreach ($e in $localEntries) {
            $k = Key $e
            if ($k -and $used.ContainsKey($k)) { continue }
            [void]$piList.AppendChild($pi.ImportNode($e, $true)); $localOnly++
        }
        if ($null -ne $locAlt) {
            if ($null -ne $alt) { [void]$pi.DocumentElement.RemoveChild($alt) }
            $alt = $pi.ImportNode($locAlt, $true)
        }

        $outCount = (Entries $piList).Count
        if ($outCount -lt $localEntries.Count) { throw "merged file would have $outCount entries, local has $($localEntries.Count)" }

        $settings = New-Object System.Xml.XmlWriterSettings
        $settings.Indent = $true; $settings.IndentChars = "`t"; $settings.NewLineChars = "`n"
        $settings.OmitXmlDeclaration = $true; $settings.ConformanceLevel = 'Fragment'
        $sw = New-Object System.IO.StringWriter
        $xw = [System.Xml.XmlWriter]::Create($sw, $settings)
        if ($null -ne $alt) { $alt.WriteTo($xw) }
        $piList.WriteTo($xw)
        $xw.Flush(); $xw.Close()
        $out = "<?xml version=`"1.0`"?>`n" + $sw.ToString() + "`n"

        $msg = "{0}: {1} entries ({2} local before), {3} play-data fields kept, {4} local-only entries kept" -f $system, $outCount, $localEntries.Count, $kept, $localOnly
        if ($DryRun) { Log "[dry run] $msg"; $merged++; continue }

        if (-not (Test-Path $locDir)) { New-Item -ItemType Directory -Path $locDir | Out-Null }
        if (Test-Path $locFile) { Copy-Item -Path $locFile -Destination "$locFile.bak" -Force }
        [IO.File]::WriteAllText("$locFile.tmp", $out, $utf8)
        Move-Item -Path "$locFile.tmp" -Destination $locFile -Force
        Set-Content -Path $stamp -Value (Get-Date -Format o) -Encoding ASCII
        Log $msg
        $merged++
    } catch {
        Log "${system}: FAILED - $($_.Exception.Message)"
        $failed++
    }
}
Log ("Done: {0} merged, {1} unchanged since last merge, {2} failed." -f $merged, $skipped, $failed)
if ($failed -gt 0) { exit 2 }
