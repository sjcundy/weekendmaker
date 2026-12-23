# RetroPie on a Raspberry Pi 5, with Windows, PSP and PS Vita

I set up a Raspberry Pi 5 with RetroPie on the TV, the same game library on a Windows laptop, and an old PSP and PS Vita. I built it between September 14 and October 7, 2026. One library on OneDrive feeds all of them. The Pi looks up the game names and artwork every night, and the laptop picks them up from there.

Most of the work was finding out why things failed. This page has the setup, the causes and fixes, and cleaned copies of my scripts.

![Diagram of the Pi, OneDrive folders and Windows laptop, with arrows showing what copies each way, and the PSP and Vita below.](media/what-copies-where.webp)

## Applies to

- **Pi:** Raspberry Pi 5, 16 GB, with Raspberry Pi OS Lite 64-bit (Debian 13, trixie) and RetroPie installed by its setup script.
- **Windows:** ES-DE 3.4.1 and RetroArch 1.22.2.
- **Handhelds:** PSP-1001 on 6.61 with ARK-4, and PS Vita PCH-1001 on 3.65 with Enso.
- **Not covered:** where to get games, BIOS files or console firmware. You need to supply your own.

These versions are from September to November 2026. The causes should still help if yours are newer, but check the commands.

## Parts and software

| Item | What I use | Notes |
| --- | --- | --- |
| Raspberry Pi 5 kit | 16 GB, came with a 256 GB card | Ordered December 23, 2025 |
| Pi card | Samsung PRO Plus 512 GB | In use since October 5, 2026. The old card still boots, so it is my backup |
| Card reader | USB-A | The USB-C one caused the first problem below |
| Controllers | Two 8BitDo SN30 Pro, each on its own 8BitDo Wireless USB Adapter 2 | Players 1 and 2. Bought in September 2026 |
| PSP | New Cameron Sino battery, 1800 mAh. 128 GB Samsung EVO Plus microSD in a Memory Stick adapter | |
| PS Vita | SD2Vita 5.0 adapter and a 128 GB microSD | Uses the game card slot, so no game cards while it's in |
| [RetroPie-Setup](https://github.com/RetroPie/RetroPie-Setup) | Installs the emulators on the Pi | There was no ready-made Pi 5 image |
| [Skyscraper](https://github.com/Gemba/skyscraper) | Looks up names and artwork from ScreenScraper | Needs your own free account |
| [rclone](https://rclone.org/bisync/) | Two-way copy between OneDrive and the Pi | 1.75.1. The Debian version was too old |

## Steps

### 1. Set up the Pi

1. Write Raspberry Pi OS Lite 64-bit to the card, using a USB-A reader.
2. Boot it, update it and run RetroPie-Setup. Do the basic install and turn on EmulationStation at startup.
3. Install each emulator through RetroPie-Setup. It makes the game folder and registers the system. EmulationStation ignores a folder it doesn't know, and hides an empty one.
4. Fix the sound before you add any games. See [no audio](#no-sound-in-any-game).
5. Test one game per system. I did 52 launch tests and all 52 worked.

### 2. Sort out the library

1. Make the folders with [New-RetroPieRomTree-2026-09-15-v0.ps1](files/windows/New-RetroPieRomTree-2026-09-15-v0.ps1). The names match RetroPie, so it copies straight across.
2. Leave arcade zips alone. The file name is how the emulator knows the game.
3. Put only games in this folder. Keep artwork, game lists and saves somewhere else.

Cleaning up first helped. My library went from 39 GB to 21 GB.

### 3. Sync it with OneDrive

1. Install rclone from rclone.org, not from Debian. Set up OneDrive as `onedrive`. **Its config file holds your login, so never share it.**
2. Put a file called `RCLONE_TEST` in the top folder on both sides. If one side goes missing, the sync stops instead of deleting the other side.
3. Edit the two paths at the top of [retropie-sync.sh](files/pi/bin/retropie-sync.sh).
4. Run it with `--dry-run --resync` by hand first and read what it would do. My script only takes one option at a time, so add `--dry-run` to its list for this.
5. Run it once with `--resync`. After that, run it with no options.

`--max-delete 25` stops the sync if more than 25% of the files would be deleted. For bisync that number is a percentage.

### 4. Get names and artwork

This takes two passes. The first one fills a cache and the second one writes the game list.

```bash
# 1. Gather, needs the internet
Skyscraper -p snes -s screenscraper --flags unattend,onlymissing
# 2. Generate, from the cache only
GL=/opt/retropie/configs/all/emulationstation/gamelists
Skyscraper -p snes -g $GL/snes -o $GL/snes/media --flags unattend
```

Close EmulationStation first. For a large first run, use `retropie-scrape.sh --bulk` inside `screen`. The nightly job only has an hour.

### 5. Automate it

Copy the scripts to `~/bin`, and the service and timer files to `/etc/systemd/system/`. Change `pi` to your own user name, then enable the timers.

| When | What |
| --- | --- |
| 3:30 AM | Two-way sync |
| 3:45 AM | Scrape, build the lists, export for Windows, sync again. Limits: 15, 10, 15 and 10 minutes |
| 4:00 AM | Backup of settings, saves and lists. Keeps the newest 7 |
| Every 5 minutes | Restarts EmulationStation if it isn't running, but not during a game or a scrape |

### 6. Set up Windows

1. Point ES-DE at the OneDrive game folder. Don't let it write there.
2. In ES-DE, tell `colecovision` to read the `coleco` folder. The Pi and ES-DE use different names.
3. Close ES-DE and run `Merge-EsdeGamelists.cmd -DryRun`, then again without the option.
4. Run it with `-Register` once to schedule it at sign-in and 7:30 AM.

The merge takes names and artwork from the Pi. It keeps the laptop's own play counts, play times, favourites and hidden games. On October 7 the first scheduled run merged 10 systems, skipped 17 that hadn't changed and had no failures. A dry run of all 27 on November 6 also had none.

### 7. Load the handhelds

Each one has a layout file that says which emulator plays each system and where its games go. Edit that, then run `Sync-Psp.cmd` or `Sync-Vita.cmd`. They back up your saves first and stop if the backup fails.

## Problems, causes and fixes

### On the Pi

#### Raspberry Pi Imager says the card is read-only

- **Cause:** the USB-C card reader, a DD-TEK. It reports that the card is write protected when it isn't. `Get-Disk` in Windows said the card was fine, but Imager believes the reader.
- **Fix:** use a different reader. I use a USB-A one now. Imager's `--cli` mode also wrote the card, because it never asks. The card itself was fine.

#### No sound in any game

- **Cause:** a background music program, `fluidsynth`, had taken over the sound device.
- **Check:** `sudo fuser -v /dev/snd/*` shows what is using it.
- **Fix:** add `-a pulseaudio` to `OTHER_OPTS` in `/etc/default/fluidsynth`, then restart. [My copy](files/pi/config/fluidsynth) shows the line.

#### ColecoVision says "romset is unknown"

- **Cause:** RetroPie had picked `lr-fbneo-cv`. That one is an arcade emulator and only accepts games it has listed.
- **Fix:** set `default = "lr-bluemsx"` in `/opt/retropie/configs/coleco/emulators.cfg`. [My copy](files/pi/config/coleco-emulators.cfg).
- **Then:** if it boots to MSX BASIC, the game file has the wrong extension. blueMSX needs `.col` to know it's a ColecoVision game.

#### Skyscraper can't write to its folder

- **Cause:** the owner didn't have write permission on the folder.
- **Fix:** `chmod 755` on it.

#### Skyscraper only matched 19 of 138 games

- **Cause:** I ran it without `-s`, so it only read its own cache, which was nearly empty.
- **Fix:** gather with `-s screenscraper` first and then generate. That matched 137 of 138.

#### rclone uploads fail with "unauthenticated"

- **Cause:** Debian's rclone is 1.60.1, which is too old for OneDrive now.
- **Fix:** install the current one. Mine is 1.75.1 in `/usr/local/bin`. Use the full path in scripts so the old one can't run by mistake.

### In the nightly job

These took the longest, because the job looked like it was working.

| What I saw | Cause | Fix |
| --- | --- | --- |
| The same system started over every night for 10 nights, and 14 systems were never reached | The time limit sent a stop signal, but `runuser -l` swallowed it. Skyscraper was killed before it saved | Run it with `setpriv`, give each phase its own limit and start with a different system each day |
| 1.8 GB and about 14,000 artwork files synced to OneDrive | Generate wrote into the game folder by default | Always give `-g` and `-o` |
| Everything was rebuilt and uploaded every night | Skyscraper rewrites its cache file even when nothing changed, so the date is useless | Compare checksums, and use rclone's `--checksum` |
| All 375 Game Gear games were marked "not found" | ScreenScraper had timed out | If more than half a system isn't found, treat it as an outage and don't record it |
| Each unknown game added about 45 seconds a night | It was looked up again every time | Keep a not-found list and clear it on the 1st of the month |
| The backup grew to 4.0 GB | It included the artwork cache | Leave out anything that can be rebuilt. It is about 35 MB now |
| EmulationStation stayed off after a bad night | The job had stopped it and then been killed | A systemd line that always restarts it, plus the 5 minute check |

After the fixes on October 7, a full run took 25 minutes. An export with nothing new takes 0.3 seconds. I also checked the artwork links. All of them worked for the four systems I counted, for example 1,733 of 1,733 on the SNES.

### On Windows

- **Files are listed but won't open.** OneDrive shows a file before it downloads it. Set the folder to **Always keep on this device**, and test by opening a game.
- **A renamed system comes back under its old name.** I had renamed `fba` to `fbneo`. While `fbneo` had no games, ES-DE loaded its built-in `fba` again. Leave it as `fba`.
- **Don't use Delete in ES-DE's metadata screen.** It deletes the game file, and the sync then deletes it from the Pi too.
- **The merge has limits.** It won't run while ES-DE is open, it doesn't try again until the next sign-in or 7:30 AM, and it doesn't run on battery. It also goes by the file date, so an export with an old date is skipped. `-Force` gets around that.

### Controllers

- **D-pad lag** was the Bluetooth signal. The Pi needs a clear line to the controller. I moved to USB adapters.
- **Pairing problems.** Two of my three Xbox Elite controllers wouldn't connect over Bluetooth. A controller firmware update fixed it. I never found the exact cause.
- **Two pads on two adapters look like one device** to the Pi. They share one profile, so buy the same model and don't run Configure Input again for the second one.
- **RetroArch's Set All Controls** on Windows also saves the settings for that port. That can override what you set up later.

## PSP

| Step | What happened |
| --- | --- |
| Firmware | It was on 2.00. I took it to 6.61, then installed ARK-4 on October 4 |
| Card | It couldn't be read after the update. I formatted it on the PSP, FAT32 with 32 KB clusters |
| Emulators | 15 separate ones plus RetroArch. The layout file shows which one plays each system |
| Too many SNES games | Snes9x TYL stops at 1,024 files in a folder. I split mine into A to Z folders |
| Folders not showing | Windows had set the read-only or archive flag on them. The script clears those flags |
| Charging | It doesn't charge over USB. Use the wall charger |
| Wi-Fi | It never saw my network. It only has 802.11b, so I left it off. Nothing here needs it |

**Losing power during a firmware update can brick a PSP.** Charge the battery to at least 80% and keep the wall charger plugged in.

## PS Vita

| Step | What happened |
| --- | --- |
| Hack | 3.65 with HENlo and VitaDeploy, then Enso, on October 5. HENlo has to be run again after every restart. Enso stays |
| PSP and PS1 games | Adrenaline 7 |
| Cartridge systems | RetroArch 1.22.2. On the Vita I use lighter cores for some: FCEUmm, Snes9x 2005, gpSP, Gearcoleco and fMSX |
| N64 | DaedalusX64 |
| Storage | SD2Vita and a 128 GB card, set up with YAMT on October 7 |
| Slow copies | Under 1 MB/s over USB for large games. Put the card in a computer's reader instead |
| USB shows the wrong card | Set the USB device to SD2Vita in VitaShell |
| Result | All 27 systems fit, with 83.89 GB free |

Both of these change the console's software. Follow the current guide for your exact model and version, and accept that it could stop working.

## Buying a handheld instead

I also looked at new handhelds in September 2026. I haven't bought one.

- **N64 is the hardest system in my library.** Cheaper handhelds with an H700 chip run the light N64 games and struggle with the rest, so I ruled them out.
- **Retroid Pocket Mini V2** was my first pick, but it was discontinued.
- **Retroid Pocket 5**, US$179, is too close in shape to the Pocket 6 I might buy later.
- **Retroid Pocket Classic**, the four-button version, is the one I picked. SNES is my largest system, and four buttons match my other pads. It has no sticks, so N64 would stay on the Pi. It was US$99, or about CA$195 landed by my estimate.

## What I learned

- **"It ran" doesn't mean "it worked".** The scrape finished every night for 10 nights and got nowhere. Check the counts, not just the log.
- **Let one machine own each folder.** The Pi writes the names and artwork, and Windows only reads them.
- **Merge, don't replace.** The laptop's play history isn't stored anywhere else.
- **Keep the old card.** Copying to the new card took 117 minutes with rpi-clone, and I can still go back.

## How I checked it

I ran the launch tests, a full nightly run on October 7, 2026 and the Windows dry run on November 6. The Vita had a check of its whole library on October 7. I cleaned the scripts below for sharing. The Bash and PowerShell files pass a syntax check, but I haven't run the cleaned copies on a Pi or a console.

## Files

I changed the user name to `pi` and shortened the folder paths to `Gaming`. Set your own before you run anything. Everything else is the same as mine.

### Raspberry Pi

From my backup of November 12, 2026.

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [retropie-sync.sh](files/pi/bin/retropie-sync.sh) | Bash | November 12, 2026 | Two-way sync of the game folder |
| [retropie-scrape.sh](files/pi/bin/retropie-scrape.sh) | Bash | November 12, 2026 | Nightly scrape, or `--bulk` for a big first run |
| [retropie-esde-export.sh](files/pi/bin/retropie-esde-export.sh) | Bash | November 12, 2026 | Builds the game lists and artwork for Windows |
| [retropie-backup.sh](files/pi/bin/retropie-backup.sh) | Bash | November 12, 2026 | Nightly backup |
| [retropie-es-ensure.sh](files/pi/bin/retropie-es-ensure.sh) | Bash | November 12, 2026 | Restarts EmulationStation if it has stopped |
| [install-es-watchdog.sh](files/pi/bin/install-es-watchdog.sh) | Bash | November 12, 2026 | Installs the 5 minute check. Run once with sudo |
| [retropie-sync.service](files/pi/systemd/retropie-sync.service) | systemd | November 12, 2026 | Runs the sync |
| [retropie-sync.timer](files/pi/systemd/retropie-sync.timer) | systemd | November 12, 2026 | 3:30 AM |
| [retropie-scrape.service](files/pi/systemd/retropie-scrape.service) | systemd | November 12, 2026 | Runs the scrape, with a 1 hour limit |
| [retropie-scrape.timer](files/pi/systemd/retropie-scrape.timer) | systemd | November 12, 2026 | 3:45 AM |
| [retropie-scrape.service.d-es-ensure.conf](files/pi/systemd/retropie-scrape.service.d-es-ensure.conf) | systemd | November 12, 2026 | Always restarts the menu after a scrape. The installer above makes this for you, as `retropie-scrape.service.d/es-ensure.conf` |
| [retropie-backup.service](files/pi/systemd/retropie-backup.service) | systemd | November 12, 2026 | Runs the backup |
| [retropie-backup.timer](files/pi/systemd/retropie-backup.timer) | systemd | November 12, 2026 | 4:00 AM |
| [retropie-es-watchdog.service](files/pi/systemd/retropie-es-watchdog.service) | systemd | November 12, 2026 | Runs the menu check |
| [retropie-es-watchdog.timer](files/pi/systemd/retropie-es-watchdog.timer) | systemd | November 12, 2026 | Every 5 minutes |
| [fluidsynth](files/pi/config/fluidsynth) | Config | November 12, 2026 | The sound fix, for `/etc/default/` |
| [coleco-emulators.cfg](files/pi/config/coleco-emulators.cfg) | Config | November 12, 2026 | The ColecoVision fix. Named `emulators.cfg` on the Pi |

### Windows

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Merge-EsdeGamelists.cmd](files/windows/Merge-EsdeGamelists.cmd) | Batch | October 7, 2026 | Double-click to merge the Pi game lists |
| [Merge-EsdeGamelists.ps1](files/windows/Merge-EsdeGamelists.ps1) | PowerShell | October 7, 2026 | The merge itself, and the scheduled task |
| [New-RetroPieRomTree-2026-09-15-v0.ps1](files/windows/New-RetroPieRomTree-2026-09-15-v0.ps1) | PowerShell | September 15, 2026 | Makes the game folders with RetroPie names |

### PSP

Copy the whole folder. The `.cmd` files expect the scripts in `_system` beside them.

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Sync-Psp.cmd](files/psp/Sync-Psp.cmd) | Batch | October 4, 2026 | **Start here.** Backs up saves, then updates the card |
| [Convert-Ps1Discs.cmd](files/psp/Convert-Ps1Discs.cmd) | Batch | October 4, 2026 | Converts your own PS1 discs for the PSP and Vita |
| [psp-layout.psd1](files/psp/_system/psp-layout.psd1) | PowerShell data | October 4, 2026 | Which emulator plays what, and where it goes |
| [PspCommon.ps1](files/psp/_system/PspCommon.ps1) | PowerShell | October 4, 2026 | Shared functions |
| [Sync-Psp.ps1](files/psp/_system/Sync-Psp.ps1) | PowerShell | October 4, 2026 | Runs the full update |
| [Backup-PspSaves.ps1](files/psp/_system/Backup-PspSaves.ps1) | PowerShell | October 4, 2026 | Copies saves off the card |
| [Sync-PspRoms.ps1](files/psp/_system/Sync-PspRoms.ps1) | PowerShell | October 4, 2026 | Copies games |
| [Sync-PspEmulators.ps1](files/psp/_system/Sync-PspEmulators.ps1) | PowerShell | October 4, 2026 | Copies emulators |
| [Sync-PspBios.ps1](files/psp/_system/Sync-PspBios.ps1) | PowerShell | October 4, 2026 | Copies your own BIOS files to RetroArch |
| [Test-PspCard.ps1](files/psp/_system/Test-PspCard.ps1) | PowerShell | October 4, 2026 | Checks the card and changes nothing |
| [Convert-Ps1Discs.ps1](files/psp/_system/Convert-Ps1Discs.ps1) | PowerShell | October 4, 2026 | The PS1 conversion. Needs PSXPackager |
| [Backup-PspSaves.cmd](files/psp/_system/launchers/Backup-PspSaves.cmd) | Batch | October 4, 2026 | Runs Backup-PspSaves on its own |
| [Sync-PspBios.cmd](files/psp/_system/launchers/Sync-PspBios.cmd) | Batch | October 4, 2026 | Runs Sync-PspBios on its own |
| [Sync-PspEmulators.cmd](files/psp/_system/launchers/Sync-PspEmulators.cmd) | Batch | October 4, 2026 | Runs Sync-PspEmulators on its own |
| [Sync-PspRoms-Prune.cmd](files/psp/_system/launchers/Sync-PspRoms-Prune.cmd) | Batch | October 4, 2026 | Runs Sync-PspRoms and removes old folders from the card |
| [Sync-PspRoms.cmd](files/psp/_system/launchers/Sync-PspRoms.cmd) | Batch | October 4, 2026 | Runs Sync-PspRoms on its own |
| [Test-PspCard.cmd](files/psp/_system/launchers/Test-PspCard.cmd) | Batch | October 4, 2026 | Runs Test-PspCard on its own |

### PS Vita

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Sync-Vita.cmd](files/vita/Sync-Vita.cmd) | Batch | October 5, 2026 | **Start here.** Backs up saves, then updates the card |
| [vita-layout.psd1](files/vita/_system/vita-layout.psd1) | PowerShell data | October 5, 2026 | Which core plays what, and where it goes |
| [VitaCommon.ps1](files/vita/_system/VitaCommon.ps1) | PowerShell | October 5, 2026 | Shared functions |
| [Sync-Vita.ps1](files/vita/_system/Sync-Vita.ps1) | PowerShell | October 5, 2026 | Runs the full update |
| [Backup-VitaSaves.ps1](files/vita/_system/Backup-VitaSaves.ps1) | PowerShell | October 5, 2026 | Copies saves off the card |
| [Sync-VitaRoms.ps1](files/vita/_system/Sync-VitaRoms.ps1) | PowerShell | October 5, 2026 | Copies games, after checking the free space |
| [Sync-VitaBios.ps1](files/vita/_system/Sync-VitaBios.ps1) | PowerShell | October 5, 2026 | Copies your own BIOS files that the cores need |
| [New-VitaPlaylists.ps1](files/vita/_system/New-VitaPlaylists.ps1) | PowerShell | October 5, 2026 | Makes the RetroArch playlists |
| [Test-VitaCard.ps1](files/vita/_system/Test-VitaCard.ps1) | PowerShell | October 5, 2026 | Checks the card and changes nothing |
| [Sync-Vita-Choose.cmd](files/vita/_system/launchers/Sync-Vita-Choose.cmd) | Batch | October 5, 2026 | Updates only the systems you type in |
| [Sync-Vita-WhatIf.cmd](files/vita/_system/launchers/Sync-Vita-WhatIf.cmd) | Batch | October 5, 2026 | Shows the sizes and copies nothing |
| [Backup-VitaSaves.cmd](files/vita/_system/launchers/Backup-VitaSaves.cmd) | Batch | October 5, 2026 | Runs Backup-VitaSaves on its own |
| [New-VitaPlaylists.cmd](files/vita/_system/launchers/New-VitaPlaylists.cmd) | Batch | October 5, 2026 | Runs New-VitaPlaylists on its own |
| [Sync-VitaBios.cmd](files/vita/_system/launchers/Sync-VitaBios.cmd) | Batch | October 5, 2026 | Runs Sync-VitaBios on its own |
| [Sync-VitaRoms-Prune.cmd](files/vita/_system/launchers/Sync-VitaRoms-Prune.cmd) | Batch | October 5, 2026 | Runs Sync-VitaRoms and removes old folders from the card |
| [Sync-VitaRoms.cmd](files/vita/_system/launchers/Sync-VitaRoms.cmd) | Batch | October 5, 2026 | Runs Sync-VitaRoms on its own |
| [Test-VitaCard.cmd](files/vita/_system/launchers/Test-VitaCard.cmd) | Batch | October 5, 2026 | Runs Test-VitaCard on its own |

### Left out

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| rclone and Skyscraper settings, and access keys | Text | Current | Left out: private. They hold logins |
| My setup notes and decision log | Markdown | September to November 2026 | Left out: private. They have my network details. The useful parts are on this page |
| One-off scripts for sorting my library | Python and PowerShell | September 26, 2026 | Left out: private. They only work on my own folders and game lists |

## Not recorded

- How the nightly job has run since November 12.
- Battery life on the PSP and the Vita.

Related: [Electronics tools](../../tools/electronics-bench.md)
