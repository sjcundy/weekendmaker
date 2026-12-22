<#
.SYNOPSIS
  One-button Vita update: back up saves, then bring ux0: in line with the OneDrive library.

.DESCRIPTION
  Steps, in order (stops before touching the Vita if the backup fails):
    1. Card check       - finds ux0: (VitaShell USB connection, or the SD2Vita card in a reader), shows free space
    2. Backup-VitaSaves - saves, states and settings to Gaming\Vita\_saves (read-only on the Vita)
    3. Sync-VitaRoms    - ROMs to ux0:roms\<system>, N64 to DaedalusX64, PSP ISOs and PS1 EBOOTs to pspemu\,
                          space check first; then -Prune: removes stale card ROM folders/files (saves are kept)
    4. Sync-VitaBios    - the BIOS files the enabled systems need, to data\retroarch\system
    5. New-VitaPlaylists - one RetroArch playlist per system with its core preset
    6. Test-VitaCard    - read-only check of apps, Adrenaline plugin line, every ISO and EBOOT
    7. Summary          - free space before/after, result of each step
  Never deletes anything from OneDrive.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Sync-Vita.ps1                     # full run, all enabled systems
  powershell -ExecutionPolicy Bypass -File .\Sync-Vita.ps1 -Systems psp,snes   # only these systems (small card)
  powershell -ExecutionPolicy Bypass -File .\Sync-Vita.ps1 -WhatIf             # sizes and what would copy; writes nothing
  powershell -ExecutionPolicy Bypass -File .\Sync-Vita.ps1 -NoPrune            # skip the card clean-up
#>
[CmdletBinding()]
param(
    [string]$Card,
    [string[]]$Systems,
    [switch]$WhatIf,
    [switch]$NoPrune
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'VitaCommon.ps1')
if ($Systems) { $Systems = @($Systems | ForEach-Object { $_ -split '[,; ]+' } | Where-Object { $_ }) }

$c = Find-VitaCard $Card
$before = Get-VitaFree $c
$results = [ordered]@{}

function Invoke-Step([string]$Name, [scriptblock]$Body) {
    Write-Host ""
    Write-Host ("==== {0} " -f $Name).PadRight(78, '=')
    try   { & $Body | Out-Host; $script:results[$Name] = 'OK' }
    catch { $script:results[$Name] = "FAILED: $($_.Exception.Message)"; Write-Host "ERROR in ${Name}: $($_.Exception.Message)" }
    try { Stop-Transcript | Out-Null } catch { }   # a failed step may leave its transcript open
}

Format-VitaCardLine $c
if ($Systems) { "Only: $($Systems -join ', ')" }
if ($WhatIf) { "WHATIF: no step will write anything" }

$sysArg = @{}
if ($Systems) { $sysArg['Systems'] = $Systems }

# Explorer copies from OneDrive leave ReadOnly flags; the Vita then can't write RetroArch's config and saves.
if (-not $WhatIf) {
    foreach ($rel in @($VitaLayout.Paths.RetroArch, 'data\DaedalusX64')) {
        $p = Join-Path $c.Root $rel
        if (Test-Path -LiteralPath $p) { Reset-VitaAttributes $p; "Cleared read-only flags under $rel" }
    }
}

Invoke-Step 'Backup saves' { & (Join-Path $PSScriptRoot 'Backup-VitaSaves.ps1') -Card $c.Letter -WhatIf:$WhatIf }
if ($results['Backup saves'] -ne 'OK' -and -not $WhatIf) {
    foreach ($k in 'Sync games', 'Sync BIOS', 'Playlists') { $results[$k] = 'not run (backup failed)' }
} else {
    Invoke-Step 'Sync games' { & (Join-Path $PSScriptRoot 'Sync-VitaRoms.ps1') -Card $c.Letter -WhatIf:$WhatIf -Prune:(-not $NoPrune) @sysArg }
    Invoke-Step 'Sync BIOS'  { & (Join-Path $PSScriptRoot 'Sync-VitaBios.ps1') -Card $c.Letter -WhatIf:$WhatIf @sysArg }
    Invoke-Step 'Playlists'  { & (Join-Path $PSScriptRoot 'New-VitaPlaylists.ps1') -Card $c.Letter -WhatIf:$WhatIf }
}
Invoke-Step 'Check card' { & (Join-Path $PSScriptRoot 'Test-VitaCard.ps1') -Card $c.Letter -FailOnProblem }

$after = Get-VitaFree $c
Write-Host ""
Write-Host ("==== Summary ").PadRight(78, '=')
foreach ($k in $results.Keys) { "{0,-14} {1}" -f $k, $results[$k] }
"{0,-14} {1:N2} GB -> {2:N2} GB" -f 'Free space', ($before/1GB), ($after/1GB)
""
if ($results.Values | Where-Object { $_ -ne 'OK' }) { "One or more steps did not finish. Logs: $(Join-Path $VitaWorkspace '_logs')" }
else { "All steps OK. On the Vita, close the USB connection in VitaShell (press O / Circle) before launching anything." }
