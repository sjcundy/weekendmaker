<#
.SYNOPSIS
  One-button PSP card update: back up saves, then bring the card in line with the OneDrive library.

.DESCRIPTION
  Steps, in order (stops before touching the card if the backup fails):
    1. Card check     - finds the card, refuses non-FAT32, shows free space
    2. Backup-PspSaves - saves, states and settings to Gaming\PSP\_saves (read-only on the card)
    3. Sync-PspRoms    - emulators + their BIOS, ROMs to each emulator's folder, PSP ISOs, PS1 EBOOTs,
                         then -Prune: removes card ROM folders that are no longer a system's home
                         (folders holding saves are kept)
    4. Sync-PspBios    - BIOS library to RetroArch's system folder
    5. Test-PspCard    - read-only check of every game folder and ISO (finds what the XMB shows as Corrupted Data)
    6. Summary         - free space before/after, result of each step
  Never deletes anything from OneDrive.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\Sync-Psp.ps1             # full run
  powershell -ExecutionPolicy Bypass -File .\Sync-Psp.ps1 -WhatIf     # show what each step would do; writes nothing
  powershell -ExecutionPolicy Bypass -File .\Sync-Psp.ps1 -NoPrune    # skip the card clean-up
#>
[CmdletBinding()]
param(
    [string]$Card,
    [switch]$WhatIf,
    [switch]$NoPrune
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'PspCommon.ps1')

$c = Find-PspCard $Card
$before = $c.Volume.SizeRemaining
$results = [ordered]@{}

function Invoke-Step([string]$Name, [scriptblock]$Body) {
    Write-Host ""
    Write-Host ("==== {0} " -f $Name).PadRight(78, '=')
    try   { & $Body; $script:results[$Name] = 'OK' }
    catch { $script:results[$Name] = "FAILED: $($_.Exception.Message)"; Write-Host "ERROR in ${Name}: $($_.Exception.Message)" }
    try { Stop-Transcript | Out-Null } catch { }   # a failed step may leave its transcript open
}

"PSP card {0}  {1:N1} GB free of {2:N1} GB  ({3})" -f $c.Root, ($before/1GB), ($c.Volume.Size/1GB), $c.Volume.FileSystem
if ($WhatIf) { "WHATIF: no step will write anything" }

Invoke-Step 'Backup saves' { & (Join-Path $PSScriptRoot 'Backup-PspSaves.ps1') -Card $c.Letter -WhatIf:$WhatIf }
if ($results['Backup saves'] -ne 'OK' -and -not $WhatIf) {
    $results['Sync ROMs and emulators'] = 'not run (backup failed)'
    $results['Sync BIOS'] = 'not run (backup failed)'
} else {
    Invoke-Step 'Sync ROMs and emulators' { & (Join-Path $PSScriptRoot 'Sync-PspRoms.ps1') -Card $c.Letter -WhatIf:$WhatIf -Prune:(-not $NoPrune) }
    Invoke-Step 'Sync BIOS' { & (Join-Path $PSScriptRoot 'Sync-PspBios.ps1') -Card $c.Letter -WhatIf:$WhatIf }
}
Invoke-Step 'Check games on card' { & (Join-Path $PSScriptRoot 'Test-PspCard.ps1') -Card $c.Letter -FailOnProblem }

$after = (Get-Volume -DriveLetter $c.Letter).SizeRemaining
Write-Host ""
Write-Host ("==== Summary ").PadRight(78, '=')
foreach ($k in $results.Keys) { "{0,-26} {1}" -f $k, $results[$k] }
"{0,-26} {1:N1} GB -> {2:N1} GB" -f 'Free space', ($before/1GB), ($after/1GB)
""
if ($results.Values | Where-Object { $_ -ne 'OK' }) { "One or more steps did not finish. Logs: $(Join-Path $PspWorkspace '_logs')" }
else { "All steps OK. Use Safely Remove, then power the PSP fully off before inserting the card." }
