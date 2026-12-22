<#
.SYNOPSIS
  Copies the BIOS library from OneDrive to RetroArch's system folder on the PSP microSD card.

.DESCRIPTION
  <Source>  ->  <Card>:\PSP\RETROARCH\SYSTEM\   (subfolders included)
  Adds new and newer files only; never deletes anything on the card.
  Copies data and timestamps only (no Windows/OneDrive attributes), then clears
  ReadOnly/Hidden/System/Archive from folders and ReadOnly/Hidden/System from files.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Sync-PspBios.ps1            # auto-detect card, copy
  powershell -ExecutionPolicy Bypass -File .\Sync-PspBios.ps1 -WhatIf    # list what would copy
#>
[CmdletBinding()]
param(
    [string]$Source = 'C:\Gaming\RetroPie\RetroPieBIOS\BIOS',
    [string]$Card,
    [switch]$WhatIf
)
$ErrorActionPreference = 'Stop'

# ---- locate card (any drive letter: reader or PSP in USB mode) ----
. (Join-Path $PSScriptRoot 'PspCommon.ps1')
$pc   = Find-PspCard $Card
$Card = $pc.Letter
$root = $pc.Root
$vol  = $pc.Volume
if (-not (Test-Path -LiteralPath $Source)) { throw "Source not found: $Source" }

$dest   = Join-Path $root 'PSP\RETROARCH\SYSTEM'
$logDir = Join-Path (Split-Path $PSScriptRoot -Parent) '_logs'
New-Item -ItemType Directory -Force -Path $logDir | Out-Null
$stamp  = '{0:yyyy-MM-dd}' -f (Get-Date)
$log    = Join-Path $logDir "sync-psp-bios-$stamp.log"
Start-Transcript -Path (Join-Path $logDir "sync-psp-bios-console-$stamp.log") -Append | Out-Null
trap { Write-Host "ERROR: $_"; Stop-Transcript | Out-Null; break }

"Card {0}  {1:N1} GB free of {2:N1} GB  ({3})" -f $root, ($vol.SizeRemaining/1GB), ($vol.Size/1GB), $vol.FileSystem
"Source $Source"
"Dest   $dest"
"Log    $log"
if ($WhatIf) { "WHATIF: nothing will be written" }

# ---- copy ----
$ra = @($Source, $dest, '*.*', '/E', '/XO', '/FFT', '/COPY:DT', '/DCOPY:T', '/R:2', '/W:2', '/NP', '/NDL', '/MT:4',
        '/XF', 'desktop.ini', "/LOG+:$log", '/TEE')
if ($WhatIf) { $ra += '/L' } else { New-Item -ItemType Directory -Force -Path $dest | Out-Null }
& robocopy.exe @ra | Out-Null
if ($LASTEXITCODE -ge 8) { throw "robocopy failed ($LASTEXITCODE)" }

# ---- normalise attributes (the PSP hides folders or lists them as files otherwise) ----
if (-not $WhatIf) {
    $dirs = @(Get-Item -LiteralPath $dest -Force) + @(Get-ChildItem -LiteralPath $dest -Directory -Recurse -Force)
    foreach ($d in $dirs) { if ($d.Attributes -ne [IO.FileAttributes]::Directory) { $d.Attributes = [IO.FileAttributes]::Normal } }
    Get-ChildItem -LiteralPath $dest -File -Recurse -Force |
        Where-Object { $_.Attributes -band ([IO.FileAttributes]'ReadOnly,Hidden,System') } |
        ForEach-Object { $_.Attributes = [IO.FileAttributes]::Archive }
    $bad = @($dirs | ForEach-Object { Get-Item -LiteralPath $_.FullName -Force } | Where-Object { $_.Attributes -ne [IO.FileAttributes]::Directory })
    "Attribute check {0}: {1} of {2} folders carry extra attributes" -f $dest, $bad.Count, $dirs.Count
}

# ---- summary ----
$src = @(Get-ChildItem -LiteralPath $Source -File -Recurse -Force | Where-Object Name -ne 'desktop.ini')
$dst = @(if (Test-Path -LiteralPath $dest) { Get-ChildItem -LiteralPath $dest -File -Recurse -Force })
""
"Source files {0,6}  {1,8:N0} MB" -f $src.Count, (($src | Measure-Object Length -Sum).Sum/1MB)
"Card files   {0,6}  {1,8:N0} MB" -f $dst.Count, (($dst | Measure-Object Length -Sum).Sum/1MB)
""
"Done. Use Safely Remove before taking the card out, and power the PSP fully off before inserting it."
Stop-Transcript | Out-Null
