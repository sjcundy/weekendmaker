# Sony DCR-HC52 Handycam repair: error C:32:11 and white LCD

My father's Sony DCR-HC52 had a white LCD, and its tape deck kept timing out with the code C:32:11. I got the picture back in October 2026 and replaced the whole tape mechanism in November. I then went back in to restore three dead buttons and replace the battery that keeps the clock running.

![Handycam LCD showing the code C:32:11 and the message Re-attach the power source.](media/code-c3211.webp)

*October 19, 2026. The LCD had a picture again, which left the tape deck fault.*

## Applies to

| Item | Details |
| --- | --- |
| Camera | Sony DCR-HC52 (MiniDV) |
| Service manual | [DCR-HC51E to HC54E, Level 2](https://www.electronica-pt.com/media/kunena/attachments/legacy/files/DCR_HC52__BR__L2.pdf). Page and part numbers below come from it. |
| Tape mechanism | Sony MD (N220) |
| Repaired | October 8 to December 14, 2026 |

I only tried the replacement mechanism in an HC52. Sellers list it for other models, but I haven't confirmed any of them.

## The faults and what fixed them

| What I saw | Cause | What I did |
| --- | --- | --- |
| LCD lit white with no picture | The FP-625 flex cable that runs through the LCD hinge | Replaced the flex. The picture came back. |
| C:32:11 and “Re-attach the power source” | The cassette compartment was missing. Someone had removed it before I got the camera. | Fitted a complete replacement mechanism |
| EASY, DISP/BATT INFO and BACK LIGHT did nothing after reassembly | I hadn't fully seated connector CN802 | Reseated it |
| Clock reset within about 10 seconds without power | The original backup cell no longer held a charge | Replaced the ML621 cell |

## Parts and tools

| Item | Details | Status |
| --- | --- | --- |
| LCD hinge flex | Sony FP-625, part 1-871-484-21 | Used. I bought three in case one didn't work. |
| Tape mechanism with drum | N220. Sony lists it as A-1437-006-A. | Used |
| Backup cell | ML621, rechargeable 3 V, 6.8 × 2.1 mm, bare cell with no tabs | Used. The original was a Sanyo. |
| Battery and AC adapter | NP-FH50 battery and AC-L200 adapter, both aftermarket | Bought for the camera |
| Opening tools | iFixit prying and opening assortment, iFixit Jimmy | Bought for this job |
| Tape | 2 mm double-sided tape, Kapton tape | On hand for the flex cables |
| Other tools | Precision screwdriver bits, tweezers, microscope, magnetic screw tray | On hand |

The two repair parts and the battery and adapter came to C$128.41 with tax and shipping. A two-pack of ML621 cells was C$8.25.

### Screws

| Manual number | Size |
| --- | --- |
| #1 | M1.7 × 2.5 mm |
| #2 | M1.7 × 4 mm |
| #3 | M1.7 × 2.5 mm, red |
| #12 | M1.7 × 5 mm, tapping |
| #15 | M1.4 × 1.5 mm |

The cassette compartment itself uses three M1.4 × 1.4 mm screws and one M1.4 × 1.0 mm.

## Take it apart

*Reference. This is the order in section 2-2 of the service manual, which I followed for the mechanism swap.*

Remove the battery and unplug the AC adapter first. Photograph each flex cable before you move it, and keep the screws from each step separate.

1. **Right cabinet, with the LCD.** Open the cassette lid, then take off the top cover and the #2 screws. Open the LCD to reach the last screws. Unplug the two cables (steps 1-13 and 1-14) before pulling the cabinet away.
2. **Front cabinet.** #1 and #2 screws.
3. **Viewfinder section, JK-367 board and bottom frame.**
4. **Lens block.** See HELP01 in the manual.
5. **VC-537 main board.** Several flex cables run from here to the tape mechanism.
6. **Tape mechanism.**

Go back together in reverse. The claw on the bottom frame has to go into the hole in the mechanism frame.

![Camcorder opened with the right cabinet folded back and its two cables still connected to the main board.](media/current-01.webp)

*October 19. The right cabinet opened. The grey cable goes to the button board and the orange one is the LCD flex.*

## Get the picture back

The backlight worked but there was no image, so I suspected the flex cable that passes through the LCD hinge. Section HELP03 of the manual shows how it folds and where the tape goes.

1. Check whether the viewfinder has a picture. If it does, the fault is probably on the LCD side.
2. Remove the right cabinet, then follow section 2-2-4 to reach the LCD.
3. Photograph the folds and tape before moving the flex.
4. Reseat both ends and test. Replace the flex if the picture doesn't return. Mine needed the new flex.
5. Refold it as HELP03 shows, then move the LCD through its full travel and watch for the picture cutting out.

![Opened LCD hinge area with the orange ribbon cable and metal frame visible.](media/current-02.webp)

*October 19. The orange flex where it passes the hinge frame.*

![Open LCD hinge held next to the camcorder with the ribbon exposed.](media/current-03.webp)

*The same area from the other side.*

## Find the cause of C:32:11

The manual lists C:32:11 as a loading motor time-out in the unload direction. Its correction is to disconnect the power and start again, which is what the blue screen asks for. The message came back on the battery and on the battery with AC connected, so I didn't think it was a power fault. The code was there before I did any work.

The deck was empty. I compared it with the manual and a video of a working camera and found that the whole cassette compartment was gone, including the top plate. The manual shows it as part 706.

![Tape deck with two white reels exposed and no cassette compartment over them.](media/empty-deck.webp)

*October 19. The reels are fully exposed. A cassette compartment should sit over them.*

I couldn't find the compartment sold separately, so I ordered a complete N220 mechanism.

## Swap the tape mechanism

The first steps come from my notes. The reassembly details come from the service manual.

1. Compare the new mechanism with the old one. Check the mounting points, the flex connectors and that the cassette compartment is there.
2. Take the camera apart in the order above and photograph the cable routing.
3. Note where the black strip marked B08 goes. On my camera it passed through a slot in the lid-side plate and ran toward the drum.
4. Move the main board and lens to the new mechanism and reconnect the flex cables.
5. Reassemble the camera. Make sure the bottom-frame claw is in its hole and connector CN802 is fully seated.
6. Power it up and check for the code. Test load and eject before you try a tape.

![Lid-side plate of the empty deck with a thin black strip marked B08 passing through a slot.](media/b08-strip.webp)

*October 19. The B08 strip passes through the plate at the centre left. I don't have a verified diagram of both ends.*

![Metal face of the tape mechanism held beside the bench.](media/current-05.webp)

*November 16. The metal side of the mechanism. I blurred the writing on the blue tab.*

![Lens block and main circuit board with orange flex ribbons exposed.](media/current-06.webp)

*November 16. The lens block and main board during the swap.*

![Tape assembly from above with the main circuit board facing upward.](media/current-07.webp)

*November 16. The main board on the tape assembly, with its flex connectors around the edge.*

The new mechanism fit, and the code was gone. Power-up, load, eject and playback all worked on November 16.

## Restore the three LCD-side buttons

A few days later I noticed that EASY, DISP/BATT INFO and BACK LIGHT did nothing, and the camera wasn't keeping the date. The buttons, RESET, the CHG light, the speaker and the backup cell are all on one small board in the right cabinet, called CF-111. It connects to the main board through a single 10-pin cable.

![Small blue CF-111 circuit board mounted inside the right cabinet, with a coin cell and white connector.](media/cf111-board.webp)

*October 19. The CF-111 board. CN802 is the connector above the coin cell. The loose end of the grey cable plugs into the main board.*

I reseated the cable between CN802 and the main board, where it plugs into CN1002, and the buttons came back. The CHG light, speaker and RESET also worked. If you have taken the right cabinet off, check this connector first.

| CN802 pin | Signal | Used for |
| ---: | --- | --- |
| 10 | XRESET | RESET button |
| 9 | REG_GND | Ground |
| 8 | BATT_INFO | DISP/BATT INFO button |
| 7 | KEY_AD3 | EASY and BACK LIGHT buttons |
| 6 | XCHARGE_LED | CHG light |
| 5 | CHARGE_LED_VDD | CHG light supply |
| 4 | LI_3V | Backup cell charging |
| 3 | GND | Ground |
| 2 | SP+ | Speaker |
| 1 | SP− | Speaker |

Pin 4 charges the backup cell. While the cable was loose the cell wasn't charging, so I had to recharge it before I could blame the cell.

## Replace the clock cell

1. **Charge the old cell first.** The manual says to connect the AC adapter, set POWER to OFF (CHG) and leave it for more than 24 hours. I left mine connected for about a week.
2. **Test it.** Set the clock, then remove both the adapter and the battery. Mine held the date with the battery fitted, but reset within about 10 seconds with both removed.
3. **Open the right cabinet** with all power disconnected.
4. **Read the marking on the cell.** Mine was a Sanyo ML621.
5. **Swap the cell.** Lift the old one out with tweezers and leave the holder on the board. Fit a new ML621 in the same direction. Don't use a CR-type cell, because the camera charges this one. Don't charge it from an outside supply.
6. **Charge the new cell in the camera,** then set the clock and repeat the test.

![Coin cell in its beige holder on the CF-111 board, marked ML621.](media/current-09.webp)

*December 1. The original Sanyo ML621, before I replaced it.*

![Side view of the same coin cell in its holder on the edge of the board.](media/cell-side.webp)

*The holder is soldered to the board and a metal clip holds the cell.*

![Opened Handycam with the right cabinet folded back and its flat cables still connected.](media/current-08.webp)

*December 1. Access for the clock cell.*

![New coin cell held in tweezers above a grey mat, with the old cell and a small clear case beside it.](media/new-cell.webp)

*December 14. The new ML621 in the tweezers. The old one is on the mat, and the spare is in its case.*

Sony lists the cell as BT901 and the holder as BH801. It says to replace them together, and that a holder can't be reused once it has been removed from the board. A parts shop listed the holder as no longer made. The cell comes out with the holder left on the board, so I bought bare cells and didn't touch the holder.

*Reference:* Sony warns that the wrong type of battery can explode, so match the ML621 marking. The camera's guide says the cell goes flat after about 3 months without the battery or adapter connected.

## How it was checked

| Check | Result |
| --- | --- |
| LCD picture | Working, October 19 |
| Viewfinder | Working, November 5 |
| C:32:11 | Gone, November 16 |
| Load, eject and tape playback | Working, November 16 |
| EASY, DISP/BATT INFO, BACK LIGHT | Working, November 21 |
| CHG light, speaker, RESET | Working, November 22 |
| Clock with the new cell | Keeps the time. Finished December 14 and confirmed since. I didn't record how long it was without power. |

## Files

No design or project files exist for this article.

Left out:

- **[DCR-HC52 Level 2 service manual](https://www.electronica-pt.com/media/kunena/attachments/legacy/files/DCR_HC52__BR__L2.pdf):** third party. It is Sony's document, linked here for the disassembly pages, cable folding, codes and connector pins.

## Not recorded

- Where both ends of the B08 strip attach
- The voltage of the old backup cell, and the brand of the new one
- Whether the tape path needed any adjustment after the swap

Related: [Board inspection and fault finding](../../bench/electronics-measurement-and-fault-finding.md)
