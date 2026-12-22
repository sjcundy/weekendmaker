# PS Vita card layout: which emulator plays each system, where its ROMs go on ux0:, and which BIOS files it needs.
# Single source of truth for Sync-VitaRoms.ps1, Sync-VitaBios.ps1, New-VitaPlaylists.ps1, Backup-VitaSaves.ps1 and Test-VitaCard.ps1.
# Edit here, then re-run Sync-Vita.cmd. Paths are relative to the root of ux0: (the drive Windows shows in VitaShell USB mode).
# Core names were checked against the files inside RetroArch.vpk 1.22.2 for Vita (2026-10-05).
@{
    Paths = @{
        Roms      = 'roms'                        # ux0:roms\<slug>\          RetroArch systems
        RetroArch = 'data\retroarch'              # ux0:data\retroarch\       config, saves, states, playlists (RetroArch_data.7z goes here)
        Bios      = 'data\retroarch\system'       # ux0:data\retroarch\system\  BIOS for RetroArch cores
        Playlists = 'data\retroarch\playlists'    # ux0:data\retroarch\playlists\<Db>.lpl  written by New-VitaPlaylists
        N64       = 'data\DaedalusX64\Roms'       # ux0:data\DaedalusX64\Roms\  DaedalusX64-vitaGL (path read from its EBOOT)
        Iso       = 'pspemu\ISO'                  # ux0:pspemu\ISO\           PSP games for Adrenaline
        Ps1Root   = 'pspemu\PSP\GAME'             # ux0:pspemu\PSP\GAME\<game>\EBOOT.PBP  PS1 games for Adrenaline (Sony POPS)
    }

    # Core files live inside the RetroArch app (title ID RETROVITA); app0:/ is RetroArch's own install folder.
    CorePath = 'app0:/{0}_libretro.self'

    # One home per system.
    #   Player  RetroArch | DaedalusX64 | Adrenaline
    #   Core    libretro core basename (RetroArch only); CoreName is its display_name from the core's .info
    #   Db      RetroArch database / playlist name (gives thumbnails and the system icon)
    #   Bios    files from RetroPieBIOS\BIOS that the core needs; BiosSub = subfolder of system\ they go in
    #   Enabled $false keeps a system off the card without deleting its card folder (use -Prune for that)
    Systems = @(
        @{ Slug = 'atari2600';       Player = 'RetroArch'; Core = 'stella2014';        CoreName = 'Atari - 2600 (Stella 2014)';                         Db = 'Atari - 2600';                                Bios = @();                                              Enabled = $true }
        @{ Slug = 'atari5200';       Player = 'RetroArch'; Core = 'atari800';          CoreName = 'Atari - 400/800/600XL/800XL/130XE/5200 (Atari800)'; Db = 'Atari - 5200';                                Bios = @('5200.rom');                                    Enabled = $true }
        @{ Slug = 'atari800';        Player = 'RetroArch'; Core = 'atari800';          CoreName = 'Atari - 400/800/600XL/800XL/130XE/5200 (Atari800)'; Db = 'Atari - 8-bit Family';                        Bios = @('ATARIXL.ROM','ATARIBAS.ROM','ATARIOSA.ROM','ATARIOSB.ROM'); Enabled = $true }
        @{ Slug = 'atari7800';       Player = 'RetroArch'; Core = 'prosystem';         CoreName = 'Atari - 7800 (ProSystem)';                           Db = 'Atari - 7800';                                Bios = @('7800 BIOS (U).rom');                           Enabled = $true }
        @{ Slug = 'atarilynx';       Player = 'RetroArch'; Core = 'handy';             CoreName = 'Atari - Lynx (Handy)';                               Db = 'Atari - Lynx';                                Bios = @('lynxboot.img');                                Enabled = $true }
        @{ Slug = 'coleco';          Player = 'RetroArch'; Core = 'gearcoleco';        CoreName = 'Coleco - ColecoVision (Gearcoleco)';                 Db = 'Coleco - ColecoVision';                       Bios = @('colecovision.rom');                            Enabled = $true }
        @{ Slug = 'nes';             Player = 'RetroArch'; Core = 'fceumm';            CoreName = 'Nintendo - NES / Famicom (FCEUmm)';                  Db = 'Nintendo - Nintendo Entertainment System';    Bios = @();                                              Enabled = $true }
        @{ Slug = 'fds';             Player = 'RetroArch'; Core = 'fceumm';            CoreName = 'Nintendo - NES / Famicom (FCEUmm)';                  Db = 'Nintendo - Family Computer Disk System';      Bios = @('disksys.rom');                                 Enabled = $true }
        @{ Slug = 'snes';            Player = 'RetroArch'; Core = 'snes9x2005';        CoreName = 'Nintendo - SNES / SFC (Snes9x 2005)';                Db = 'Nintendo - Super Nintendo Entertainment System'; Bios = @();                                           Enabled = $true }
        @{ Slug = 'gb';              Player = 'RetroArch'; Core = 'gambatte';          CoreName = 'Nintendo - Game Boy / Color (Gambatte)';             Db = 'Nintendo - Game Boy';                         Bios = @();                                              Enabled = $true }
        @{ Slug = 'gbc';             Player = 'RetroArch'; Core = 'gambatte';          CoreName = 'Nintendo - Game Boy / Color (Gambatte)';             Db = 'Nintendo - Game Boy Color';                   Bios = @();                                              Enabled = $true }
        @{ Slug = 'gba';             Player = 'RetroArch'; Core = 'gpsp';              CoreName = 'Nintendo - Game Boy Advance (gpSP)';                 Db = 'Nintendo - Game Boy Advance';                 Bios = @('gba_bios.bin');                                Enabled = $true }
        @{ Slug = 'megadrive';       Player = 'RetroArch'; Core = 'genesis_plus_gx';   CoreName = 'Sega - MS/GG/MD/CD (Genesis Plus GX)';               Db = 'Sega - Mega Drive - Genesis';                 Bios = @();                                              Enabled = $true }
        @{ Slug = 'mastersystem';    Player = 'RetroArch'; Core = 'genesis_plus_gx';   CoreName = 'Sega - MS/GG/MD/CD (Genesis Plus GX)';               Db = 'Sega - Master System - Mark III';             Bios = @();                                              Enabled = $true }
        @{ Slug = 'gamegear';        Player = 'RetroArch'; Core = 'genesis_plus_gx';   CoreName = 'Sega - MS/GG/MD/CD (Genesis Plus GX)';               Db = 'Sega - Game Gear';                            Bios = @();                                              Enabled = $true }
        @{ Slug = 'sg-1000';         Player = 'RetroArch'; Core = 'genesis_plus_gx';   CoreName = 'Sega - MS/GG/MD/CD (Genesis Plus GX)';               Db = 'Sega - SG-1000';                              Bios = @();                                              Enabled = $true }
        @{ Slug = 'segacd';          Player = 'RetroArch'; Core = 'genesis_plus_gx';   CoreName = 'Sega - MS/GG/MD/CD (Genesis Plus GX)';               Db = 'Sega - Mega-CD - Sega CD';                    Bios = @('bios_CD_U.bin','bios_CD_E.bin','bios_CD_J.bin'); Enabled = $true }
        @{ Slug = 'sega32x';         Player = 'RetroArch'; Core = 'picodrive';         CoreName = 'Sega - MS/GG/MD/CD/32X (PicoDrive)';                 Db = 'Sega - 32X';                                  Bios = @();                                              Enabled = $true }
        @{ Slug = 'pcengine';        Player = 'RetroArch'; Core = 'mednafen_pce_fast'; CoreName = 'NEC - PC Engine / CD (Beetle PCE FAST)';             Db = 'NEC - PC Engine - TurboGrafx 16';             Bios = @('syscard3.pce');                                Enabled = $true }
        @{ Slug = 'ngp';             Player = 'RetroArch'; Core = 'mednafen_ngp';      CoreName = 'SNK - Neo Geo Pocket / Color (Beetle NeoPop)';       Db = 'SNK - Neo Geo Pocket';                        Bios = @();                                              Enabled = $true }
        @{ Slug = 'ngpc';            Player = 'RetroArch'; Core = 'mednafen_ngp';      CoreName = 'SNK - Neo Geo Pocket / Color (Beetle NeoPop)';       Db = 'SNK - Neo Geo Pocket Color';                  Bios = @();                                              Enabled = $true }
        @{ Slug = 'wonderswan';      Player = 'RetroArch'; Core = 'mednafen_wswan';    CoreName = 'Bandai - WonderSwan/Color (Beetle Wonderswan)';      Db = 'Bandai - WonderSwan';                         Bios = @();                                              Enabled = $true }
        @{ Slug = 'wonderswancolor'; Player = 'RetroArch'; Core = 'mednafen_wswan';    CoreName = 'Bandai - WonderSwan/Color (Beetle Wonderswan)';      Db = 'Bandai - WonderSwan Color';                   Bios = @();                                              Enabled = $true }
        @{ Slug = 'virtualboy';      Player = 'RetroArch'; Core = 'mednafen_vb';       CoreName = 'Nintendo - Virtual Boy (Beetle VB)';                 Db = 'Nintendo - Virtual Boy';                      Bios = @();                                              Enabled = $true }
        @{ Slug = 'intellivision';   Player = 'RetroArch'; Core = 'freeintv';          CoreName = 'Mattel - Intellivision (FreeIntv)';                  Db = 'Mattel - Intellivision';                      Bios = @('exec.bin','grom.bin');                         Enabled = $true }
        @{ Slug = 'videopac';        Player = 'RetroArch'; Core = 'o2em';              CoreName = 'Magnavox - Odyssey2 / Philips Videopac+ (O2EM)';     Db = 'Magnavox - Odyssey2';                         Bios = @('o2rom.bin');                                   Enabled = $true }
        @{ Slug = 'channelf';        Player = 'RetroArch'; Core = 'freechaf';          CoreName = 'Fairchild - ChannelF (FreeChaF)';                    Db = 'Fairchild - Channel F';                       Bios = @('sl31253.bin','sl31254.bin','sl90025.bin');     Enabled = $true }
        @{ Slug = 'vectrex';         Player = 'RetroArch'; Core = 'vecx';              CoreName = 'GCE - Vectrex (vecx)';                               Db = 'GCE - Vectrex';                               Bios = @();                                              Enabled = $true }
        @{ Slug = 'msx';             Player = 'RetroArch'; Core = 'fmsx';              CoreName = 'Microsoft - MSX (fMSX)';                             Db = 'Microsoft - MSX';                             Bios = @('MSX.ROM','MSX2.ROM','MSX2EXT.ROM','MSX2P.ROM','MSX2PEXT.ROM','DISK.ROM','FMPAC.ROM','KANJI.ROM','MSXDOS2.ROM','PAINTER.ROM','RS232.ROM'); Enabled = $true }
        @{ Slug = 'zxspectrum';      Player = 'RetroArch'; Core = 'fuse';              CoreName = 'Sinclair - ZX Spectrum (Fuse)';                      Db = 'Sinclair - ZX Spectrum';                      Bios = @();                                              Enabled = $true }
        @{ Slug = 'amstradcpc';      Player = 'RetroArch'; Core = 'cap32';             CoreName = 'Amstrad - CPC/GX4000 (Caprice32)';                   Db = 'Amstrad - CPC';                               Bios = @();                                              Enabled = $true }
        @{ Slug = 'c64';             Player = 'RetroArch'; Core = 'vice_x64';          CoreName = 'Commodore - C64 (VICE x64, fast)';                   Db = 'Commodore - 64';                              Bios = @();                                              Enabled = $true }
        @{ Slug = 'gameandwatch';    Player = 'RetroArch'; Core = 'gw';                CoreName = 'Handheld Electronic (GW)';                           Db = 'Handheld Electronic Game';                    Bios = @();                                              Enabled = $true }
        @{ Slug = 'fba';             Player = 'RetroArch'; Core = 'fbneo';             CoreName = 'Arcade (FinalBurn Neo)';                             Db = 'FBNeo - Arcade Games';                        Bios = @();                                              Enabled = $true }
        @{ Slug = 'neogeo';          Player = 'RetroArch'; Core = 'fbneo';             CoreName = 'Arcade (FinalBurn Neo)';                             Db = 'SNK - Neo Geo';                               Bios = @('neogeo.zip'); BiosSub = 'fbneo';               Enabled = $true }
        @{ Slug = 'arcade';          Player = 'RetroArch'; Core = 'mame2003_plus';     CoreName = 'Arcade (MAME 2003-Plus)';                            Db = 'MAME 2003-Plus';                              Bios = @();                                              Enabled = $true }
        @{ Slug = 'n64';             Player = 'DaedalusX64'; Path = 'data\DaedalusX64\Roms';                                                                                                          Bios = @();                                              Enabled = $true }
    )

    # PSP games: library roms\psp\*.iso|*.cso -> ux0:pspemu\ISO\  (Adrenaline lists them under Game > Memory Stick)
    Psp = @{ Slug = 'psp'; Enabled = $true }
    # PS1 games: each library .pbp (a POPS EBOOT, checked by the script) -> ux0:pspemu\PSP\GAME\<game name>\EBOOT.PBP
    Ps1 = @{ Slug = 'psx'; Enabled = $true }

    # Left on the PC: dreamcast (Flycast on Vita is experimental), saturn, other computers, ports, scummvm, mame-* variants.
}
