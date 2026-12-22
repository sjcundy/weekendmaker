# Shared helpers for the PSP card scripts. Dot-source: . "$PSScriptRoot\PspCommon.ps1"

$PspWorkspace = Split-Path $PSScriptRoot -Parent          # ...\Gaming\PSP
$PspLayout    = Import-PowerShellDataFile (Join-Path $PSScriptRoot 'psp-layout.psd1')

function Find-PspCard([string]$Card) {
    if (-not $Card) {
        $found = @(Get-PSDrive -PSProvider FileSystem | Where-Object {
            $_.Root -ne "$env:SystemDrive\" -and (Test-Path -LiteralPath (Join-Path $_.Root 'PSP\SYSTEM'))
        })
        if ($found.Count -eq 0) { throw "No PSP card found. Put the card in the reader, or connect the PSP by USB and choose Settings > USB Connection on the PSP." }
        if ($found.Count -gt 1) { throw "Found $($found.Count) drives with PSP\SYSTEM ($(($found.Name | ForEach-Object { "${_}:" }) -join ', ')). Disconnect one, or re-run with -Card <letter>." }
        $Card = $found[0].Name
    }
    $Card = $Card.TrimEnd(':\')
    $root = "$($Card):\"
    if (-not (Test-Path -LiteralPath (Join-Path $root 'PSP'))) { throw "$root has no PSP folder; is this the PSP card?" }
    $vol = Get-Volume -DriveLetter $Card
    if ($vol.FileSystem -ne 'FAT32') { throw "$root is $($vol.FileSystem); the PSP needs FAT32." }
    [pscustomobject]@{ Letter = $Card; Root = $root; Volume = $vol }
}

$PspLogKeepDays = 90      # _logs files older than this are deleted when any script starts

function Start-PspLog([string]$Name) {
    $logDir = Join-Path $PspWorkspace '_logs'
    New-Item -ItemType Directory -Force -Path $logDir | Out-Null
    Get-ChildItem -LiteralPath $logDir -File -Filter '*.log' -ErrorAction SilentlyContinue |
        Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-$PspLogKeepDays) } |
        Remove-Item -Force -ErrorAction SilentlyContinue
    $stamp = '{0:yyyy-MM-dd}' -f (Get-Date)
    Start-Transcript -Path (Join-Path $logDir "$Name-console-$stamp.log") -Append | Out-Null
    Join-Path $logDir "$Name-$stamp.log"
}

function Invoke-PspRobo([string]$From, [string]$To, [string[]]$Files, [string[]]$Extra, [string]$Log, [switch]$List) {
    $ra = @($From, $To) + $Files + $Extra + @('/XO','/FFT','/COPY:DT','/DCOPY:T','/R:2','/W:2','/NP','/NDL','/MT:4',"/LOG+:$Log",'/TEE')
    if ($List) { $ra += '/L' }
    & robocopy.exe @ra | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "robocopy failed ($LASTEXITCODE) for $From" }
}

# Folders: plain directories (the PSP hides ReadOnly folders and lists Archive folders as files).
# Files: drop ReadOnly/Hidden/System.
function Reset-PspAttributes([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) { return }
    $dirs = @(Get-Item -LiteralPath $Path -Force) + @(Get-ChildItem -LiteralPath $Path -Directory -Recurse -Force)
    foreach ($d in $dirs) { if ($d.Attributes -ne [IO.FileAttributes]::Directory) { $d.Attributes = [IO.FileAttributes]::Normal } }
    Get-ChildItem -LiteralPath $Path -File -Recurse -Force |
        Where-Object { $_.Attributes -band ([IO.FileAttributes]'ReadOnly,Hidden,System') } |
        ForEach-Object { $_.Attributes = [IO.FileAttributes]::Archive }
}

function Show-PspAttrReport([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) { return }
    $items = @(Get-Item -LiteralPath $Path -Force) + @(Get-ChildItem -LiteralPath $Path -Directory -Recurse -Force)
    $bad = @($items | Where-Object { $_.Attributes -ne [IO.FileAttributes]::Directory })
    "Attribute check {0}: {1} of {2} folders carry extra attributes (ReadOnly/Hidden/System/Archive)" -f $Path, $bad.Count, $items.Count
    $bad | Select-Object -First 5 | ForEach-Object { "   {0}  [{1}]" -f $_.FullName, $_.Attributes }
}
