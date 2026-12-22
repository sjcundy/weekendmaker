# PSP card layout: which emulator plays each system, and where its ROMs live on the card.
# Single source of truth for Sync-PspEmulators.ps1 and Sync-PspRoms.ps1. Edit here, then re-run the sync.
# Paths are relative to the card root. FAT32 is case-insensitive, so 'roms' and 'ROMS' are the same folder.
@{
    # Standalone emulators: Emulators\<Folder>\GAME\<CardFolder>\  ->  <card>:\PSP\GAME\<CardFolder>\  (Folder and CardFolder are the same name)
    # Bios: files copied from RetroPieBIOS\BIOS into the emulator's own folder (my own library).
    Emulators = @(
        @{ Folder = 'PSP2600';        CardFolder = 'PSP2600';   Version = '1.2.0 (fw5x)';                    Bios = @() }
        @{ Folder = 'Atari800';   CardFolder = 'Atari800';  Version = '2.1.0.1 (Akop Karapetyan)';       Bios = @('5200.rom') }
        @{ Folder = 'PSP7800';        CardFolder = 'PSP7800';   Version = '1.2.0 (fw5x)';                    Bios = @() }
        @{ Folder = 'PSPColem';       CardFolder = 'PSPColem';  Version = '1.3.1 (fw5x)';                    Bios = @() }
        @{ Folder = 'NesterJ';        CardFolder = 'NesterJ';   Version = '1.20 beta 2 (1.0 build)';         Bios = @('disksys.rom') }
        @{ Folder = 'Snes9xTYL'; CardFolder = 'Snes9xTYL'; Version = 's9xTYLme mod 180404';             Bios = @() }
        @{ Folder = 'RIN';            CardFolder = 'RIN';       Version = '1.32';                            Bios = @() }
        @{ Folder = 'gpSPKai';       CardFolder = 'gpSPKai';   Version = 'UO gpSP Kai 3.4 test 4 b230 (fat)'; Bios = @('gba_bios.bin') }
        @{ Folder = 'PicoDrive';      CardFolder = 'PicoDrive'; Version = '1.92.3';                          Bios = @() }
        @{ Folder = 'SMSPlus';   CardFolder = 'SMSPlus';   Version = '1.3.1 (Akop Karapetyan)';         Bios = @() }
        @{ Folder = 'PCEforPSP';    CardFolder = 'PCEforPSP'; Version = '0.7 (PCEP07)';                    Bios = @() }
        @{ Folder = 'RACE';       CardFolder = 'RACE';      Version = '2.16 (Akop Karapetyan)';          Bios = @() }
        @{ Folder = 'eMulator';   CardFolder = 'eMulator';  Version = '0.82f';                           Bios = @() }
        @{ Folder = 'HandyPSP';      CardFolder = 'HandyPSP';  Version = '0.95.1 (Akop Karapetyan)';        Bios = @('lynxboot.img') }
        @{ Folder = 'fMSX';       CardFolder = 'fMSX';      Version = '3.5.41 (Akop Karapetyan)';        Bios = @() }
    )

    # One home per system. Player = an Emulators CardFolder above, or 'RetroArch' (Core = RetroArch PSP core).
    # Split = $true puts ROMs in 0-9 / A..Z / # subfolders (emulator file browsers that cap at 1024 entries).
    Systems = @(
        @{ Slug = 'atari2600';       Player = 'PSP2600';   Path = 'PSP\GAME\PSP2600\roms' }
        @{ Slug = 'atari5200';       Player = 'Atari800';  Path = 'PSP\GAME\Atari800\games\atari5200' }
        @{ Slug = 'atari800';        Player = 'Atari800';  Path = 'PSP\GAME\Atari800\games\atari800' }
        @{ Slug = 'atari7800';       Player = 'PSP7800';   Path = 'PSP\GAME\PSP7800\roms' }
        @{ Slug = 'coleco';          Player = 'PSPColem';  Path = 'PSP\GAME\PSPColem\roms' }
        @{ Slug = 'nes';             Player = 'NesterJ';   Path = 'PSP\GAME\NesterJ\ROMS\nes' }
        @{ Slug = 'fds';             Player = 'NesterJ';   Path = 'PSP\GAME\NesterJ\ROMS\fds' }
        @{ Slug = 'snes';            Player = 'Snes9xTYL'; Path = 'PSP\GAME\Snes9xTYL\ROMS'; Split = $true }
        @{ Slug = 'gb';              Player = 'RIN';       Path = 'PSP\GAME\RIN\ROMS\gb' }
        @{ Slug = 'gbc';             Player = 'RIN';       Path = 'PSP\GAME\RIN\ROMS\gbc' }
        @{ Slug = 'gba';             Player = 'gpSPKai';   Path = 'PSP\GAME\gpSPKai\GBA\ROM'; Split = $true }
        @{ Slug = 'megadrive';       Player = 'PicoDrive'; Path = 'PSP\GAME\PicoDrive\ROMS' }
        @{ Slug = 'mastersystem';    Player = 'SMSPlus';   Path = 'PSP\GAME\SMSPlus\ROMS\mastersystem' }
        @{ Slug = 'gamegear';        Player = 'SMSPlus';   Path = 'PSP\GAME\SMSPlus\ROMS\gamegear' }
        @{ Slug = 'pcengine';        Player = 'PCEforPSP'; Path = 'PSP\GAME\PCEforPSP\ROMS' }
        @{ Slug = 'ngp';             Player = 'RACE';      Path = 'PSP\GAME\RACE\games\ngp' }
        @{ Slug = 'ngpc';            Player = 'RACE';      Path = 'PSP\GAME\RACE\games\ngpc' }
        @{ Slug = 'wonderswan';      Player = 'eMulator';  Path = 'PSP\GAME\eMulator\ROMS\wonderswan' }
        @{ Slug = 'wonderswancolor'; Player = 'eMulator';  Path = 'PSP\GAME\eMulator\ROMS\wonderswancolor' }
        @{ Slug = 'atarilynx';       Player = 'HandyPSP';  Path = 'PSP\GAME\HandyPSP\games' }
        @{ Slug = 'msx';             Player = 'fMSX';      Path = 'PSP\GAME\fMSX\ROMS' }
        @{ Slug = 'sg-1000';         Player = 'RetroArch'; Core = 'gearsystem'; Path = 'PSP\RETROARCH\DOWNLOADS\sg-1000' }
        @{ Slug = 'intellivision';   Player = 'RetroArch'; Core = 'freeintv';   Path = 'PSP\RETROARCH\DOWNLOADS\intellivision' }
        @{ Slug = 'videopac';        Player = 'RetroArch'; Core = 'o2em';       Path = 'PSP\RETROARCH\DOWNLOADS\videopac' }
        @{ Slug = 'channelf';        Player = 'RetroArch'; Core = 'freechaf';   Path = 'PSP\RETROARCH\DOWNLOADS\channelf' }
        @{ Slug = 'zxspectrum';      Player = 'RetroArch'; Core = 'fuse';       Path = 'PSP\RETROARCH\DOWNLOADS\zxspectrum' }
        @{ Slug = 'amstradcpc';      Player = 'RetroArch'; Core = 'crocods';    Path = 'PSP\RETROARCH\DOWNLOADS\amstradcpc' }
        @{ Slug = 'c64';             Player = 'RetroArch'; Core = 'frodo';      Path = 'PSP\RETROARCH\DOWNLOADS\c64' }
        @{ Slug = 'gameandwatch';    Player = 'RetroArch'; Core = 'gw';         Path = 'PSP\RETROARCH\DOWNLOADS\gameandwatch' }
    )

    # PS1 games: each library .pbp (a POPS EBOOT, checked by the script) becomes <card>:\PSP\GAME\<game name>\EBOOT.PBP.
    # ARK-4 plays them with Sony's PS1 emulator. Saves land in PSP\SAVEDATA\<disc id>.
    Ps1 = @{ Slug = 'psx'; Root = 'PSP\GAME' }
}
