# Gikfun GK1023 SMD practice board: hot plate reflow and rework

Before assembling REV0.2 of my dimmer prototype, I used a Gikfun surface-mount practice board to try my solder paste, placement and hotplate routine and review my iron setup. I reflowed one side on the hotplate and worked on the other side with an iron. I'd recommend a kit like this if you want to try the same process on a board you can afford to rework.

![Red Gikfun practice board covered in small resistors and yellow LEDs, sitting on a hotplate.](media/before-reflow.webp)

*December 10, 2026. The LED side on the hotplate, just before the paste melted.*

## Applies to

| Item | Details |
| --- | --- |
| Kit | [Gikfun GK1023](https://www.amazon.ca/dp/B0BNCW2M9N) surface-mount practice kit |
| Front, the LED side | 0805 and 0603 resistors and LEDs, a ruler along each long edge and 5 V pads at both ends |
| Back, the practice side | 0402, 0603 and 0805 parts, 0603 resistor packs, two SO-14 chips and two QFP-44 chips |
| Sessions | December 10, 2026 (front) and December 14, 2026 (back) |

I had three Gikfun kits on hand and hadn't written down which one I used. Both sides in my microscope clips match the seller's photos of the front and back of the GK1023 board.

## Parts, materials and tools

| Item | Details | What the record shows |
| --- | --- | --- |
| Practice kit | Gikfun GK1023 | Used. Matched from the clips. |
| Resistors, front | Marked 331, which is 330 Ω | Used |
| Resistor packs, back | Marked 102, which is 1 kΩ, 8 terminals | Used |
| Solder paste | Grey paste from a syringe | Used. I have [MECHANIC XGZ40, Sn63/Pb37, 183 °C](../../tools/electronics-bench.md), but I didn't record whether it was the one I used. |
| Hotplate | [TLBZK, 100 × 100 mm](../../bench/electronics-bench-reference.md#7-hot-plate) | A plate with the same heating surface and display is in the clips |
| Soldering iron with a fine bent tip | My station is the [AIFEN A902](../../bench/electronics-bench-reference.md#4-soldering-station--aifen-a902) | Used on the back. The tip isn't recorded. |
| Microscope | [Andonstar AD249S-M](../../bench/electronics-bench-reference.md#11-microscope--andonstar-ad249s-m) | Used for both sessions |
| Tweezers and gloves | | Used |

## What I did on the front

This took about an hour from the first resistor to a finished board. The times come from the clips.

1. **Put paste on the pads and placed the parts.** I dabbed paste on both pads of each part and set the part into it with tweezers. The 0805 rows went first.

   ![Close-up of two yellow LEDs sitting in grey solder paste, with one deposit spreading past its pad.](media/paste-and-leds.webp)

   *0805 LEDs placed in the paste. The deposit at the bottom right is larger than its pad.*

2. **Moved on to the 0603 rows.** These were messier. Some paste ran past the pads and some parts sat crooked.

   ![Paste smeared from one 0603 pad across the white outline toward the next row, beside a crooked LED.](media/smeared-paste.webp)

   *Paste smeared between two 0603 rows.*

3. **Checked the whole board** under the microscope before heating it.
4. **Moved it to the hotplate.** The plate was already switched on.
5. **Watched the paste melt.** The dull grey deposits turned shiny about 8 minutes after the board went on the plate.
6. **Nudged the crooked parts** with tweezers while the solder was still liquid.
7. **Took the board off** about 11 minutes after it went on.

![Close-up of the four 0603 rows after the solder melted, with a few LEDs in the bottom row turned at an angle.](media/solder-melted.webp)

*After the solder melted. The 0805 parts pulled themselves fairly straight. Several of the 0603 LEDs in the bottom row were still crooked, which is where I used the tweezers.*

![The finished LED side of the practice board tilted on the hotplate.](media/front-finished.webp)

*The front just before I lifted it off.*

## What I did on the back

By the time the December 14 clips start, the larger resistors and capacitors were already on the board.

1. **Fitted the 0603 resistor packs.** I added flux, held each pack with tweezers and soldered its eight terminals with a fine bent tip.

   ![Fine bent soldering tip touching the end of a small black resistor pack marked 102, with two more packs beside it.](media/resistor-pack.webp)

   *Working along the resistor packs. Each one has four terminals on each side.*

2. **Went back over the packs** with more flux to clean up the joints.
3. **Soldered an SO-14 chip,** then took it off again and put it back.

   ![Fourteen solder-covered pads around the printed label SO-14 with the chip removed.](media/so14-removed.webp)

   *The SO-14 pads after I removed the chip.*

   ![SO-14 chip soldered in place with shiny flux around it.](media/so14-fitted.webp)

   *The chip soldered back on.*

4. **Soldered a QFP-44 chip,** with 11 pins on each side.

   ![Corner of a square black chip with closely spaced soldered pins on two sides.](media/qfp44.webp)

   *Two sides of the QFP-44 chip after soldering.*

5. **Reworked the 0402 resistors,** which are the smallest parts on the board. Two of them had to be repositioned.

   ![Two rows of five tiny resistors under the label 0402 resistance.](media/0402-resistors.webp)

   *The 0402 resistors at the end of the session.*

## Try it yourself

*Reference. These steps come from my bench notes and not from this run.*

1. Clean the pads with isopropyl alcohol and let them dry.
2. Use a small dot of paste on each pad. It shouldn't reach the next pad.
3. Place the parts, then check them all under magnification while the board is cool.
4. For Sn63/Pb37 paste, bring the plate to 150 °C, hold for 60 to 90 seconds, then raise it to between 190 and 210 °C. Use your paste maker's profile if it is different.
5. Take the board off soon after every joint has turned shiny. Let it cool without moving it.
6. Look for bridges, crooked parts and dull joints. Fix them with flux and a fine iron tip.
7. Check for a short between + and − before connecting power. The seller lists 3 to 5 V for the LED side. Powering one end lights half the LEDs, and powering both ends lights them all.

The full procedures are in [paste-and-place reflow](../../bench/electronics-bench-reference.md#8-smd-paste-and-place-reflow-sequence), [rework](../../bench/electronics-bench-reference.md#9-smd-rework-sequence) and [soldering and rework](../../bench/electronics-soldering-and-rework.md).

## What the clips show

- The 0603 parts were harder than the 0805 parts. More of them ended up crooked, and more paste went where it shouldn't.
- The 0805 parts mostly straightened themselves when the solder melted.
- Crooked parts could still be moved with tweezers while the board was on the plate.

I finished this practice before moving on to the dimmer prototype.

## Files

No design or project files exist for this article.

## Not recorded

- The hotplate setting. The display is only partly in view in the clips.
- Which paste I used, and the iron temperature and tip
- Whether I powered the LED side, and how many LEDs lit
- How the larger resistors and capacitors on the back were soldered
