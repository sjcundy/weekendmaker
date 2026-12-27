# 3D printed box for three Motorola T210TP walkie-talkies

My son got a set of three Motorola T210TP walkie-talkies for Christmas, and this box was his idea. He came up with the concept: one hinged box for the three radios and their charger. I helped him turn it into a model and print it. Each radio lies on its side in its own pocket, with its antenna on a ledge, so it only goes in one way round. I measured the radios and printed the test pieces on December 26, 2026, and the finished box was together on December 27. Everything fits well.

Most of the trial and error was in the latch. The first one held when I shook it, but it opened too easily.

![Open black printed box with three red and black radios lying on their sides and a charger in the front bay.](media/open-box.webp)

*December 27, 2026. The three radios and the charger in the box.*

## Applies to

- **Radio:** Motorola TALKABOUT T210TP, the black and red three-pack. Mine measure 112.5 mm long without the antenna, 54.5 mm wide and 32 mm thick. Check yours against the [fit table](#sizes-and-fits), and leave the belt clips off. I didn't allow for them.
- **Charger:** the plug-in charger with the double micro-USB cable that came with the radios.
- **Printer:** the tray and lid are each 174.4 × 216.4 mm, so you need a bed of at least 220 mm one way. I used a Bambu Lab X1 Carbon with a 0.4 mm nozzle.
- **Colours:** the white artwork is set 0.6 mm into the lid beside the black, so it needs a printer that can change colours within a layer. On a one-colour printer, print the lid in one colour. The artwork is flush with the lid, so it won't show.

## Parts, materials and tools

| Item | What I used | What a substitute needs |
| --- | --- | --- |
| Filament | Bambu Lab PLA Basic, black and white | Any PLA should do. My slicer estimate is roughly 400 g for the tray, lid and latch, almost all black |
| Hinge and latch pins | Four 3 × 40 mm steel pins, from the [Bambu Lab D3 stainless dowel pin set](https://ca.store.bambulab.com/products/d3-stainless-steel-dowel-pin) | 3 mm across and 40 mm long. A longer pin sticks out |
| Calipers | For the radio | |

## Sizes and fits

These are design dimensions from the files. The radio sizes are my caliper readings, to the nearest 0.5 mm.

| Part | Radio or pin | In the model |
| --- | --- | --- |
| Box, closed | | 174.4 wide × 217.9 deep × 63.9 mm high, with the hinge and latch |
| Radio pocket, body | 112.5 long × 32 mm thick | 114.5 × 34 mm, so 1 mm on each side |
| Antenna slot | 14 mm thick | 18 mm, so 2 mm on each side |
| Radio height above the tray | 54.5 mm wide | 8 mm stands proud, with 2 mm left under the lid |
| Charger bay | | 168 × 44 mm |
| Pin hole that grips | 3 mm pin | 3.3 mm |
| Pin hole that turns, in the hinge | 3 mm pin | 3.7 mm |
| Pin hole that turns, in the latch | 3 mm pin | 3.5 mm |

The body of the radio takes the weight. The ledge sits 0.5 mm below the antenna.

![Two radios on a cutting mat, one standing on edge to show the long red push-to-talk button on its side.](media/button-side.webp)

*December 26, 2026. This side goes down in the box. The push-to-talk button is the ribbed part near the top.*

The radios lie on their push-to-talk side, so there is a 2 mm recess in the floor under the button. That keeps it from being held down in storage. You can see the three recesses in the empty tray.

![Empty black tray from above, with three pockets, a shallow rectangle in each floor, antenna ledges, three small wells and a long front bay.](media/empty-tray.webp)

*The tray. The dip across the middle of the pockets is for your fingers. The three small wells on the right are for bits and pieces.*

## Print and assemble

1. **Print the fit test first.** It is one pocket with thin walls. The radio should drop in and lift out easily, with the antenna on the ledge.

   ![Radio beside a narrow black test pocket, then lying in it on its side with the antenna along the ledge.](media/fit-test.webp)

   *The fit test with a radio beside it, and in it.*

2. **Try the radio the wrong way round.** It shouldn't go in. The antenna end is narrower than the body, so mine only fits one way.
3. **Print the pin and logo test, and try a pin in it.** The block on the back has one hole of each size. The pin should stay in the 3.3 mm hole and turn in the 3.7 mm one. Holes print small on my printer, so [test yours before printing the box](../../bench/test-fitting-printed-parts.md).
4. **Print the tray, lid and latch.** These are the settings saved in my project:

   | Setting | Value |
   | --- | --- |
   | Profile | 0.20mm Standard, 0.4 mm nozzle |
   | Walls | 2 |
   | Infill | 15% grid |
   | Supports | None |
   | Plate | Textured PEI, which gives the lid its rough finish |
   | Temperatures | 220 °C nozzle, 55 °C bed |
   | Tray | Floor down |
   | Lid | Artwork down |
   | Latch | On its side |

   The files already open this way up. Check the lid in the slicer: it is one object with 43 parts, and they may all come in as one colour. Set part 1 to black and the rest to white.

5. **Fit the hinge pins.** Set the lid on the tray and push one pin into each hinge from the side nearest the middle of the box. The outer end of each hinge is closed.
6. **Fit the latch.** Hold it between the two ears on the lid and push a pin in from the right. Push the last pin through the two ears on the tray, also from the right. That is the one the latch hooks under.
7. **Check that all four pins sit just inside their holes** and that the lid and latch swing freely.

If a pin has to come out, there is a 1.2 mm hole in the closed end to push it through with a piece of wire.

![White latch on the front of the closed black box, hanging from two ears on the lid, with grooves in the box on both sides.](media/latch.webp)

*The finished latch, closed.*

## What I tried and learned

![Bag of five steel pins, a black plate with a small block, a white latch and a white plate with four ears.](media/test-parts.webp)

*The test pieces: the pins, the back of the pin and logo test, a latch and the plate I tried it on.*

**Close one end of the pin holes.** The pins grip in the outer loops and turn in the middle one. The first design had holes that went right through. I had one end of each closed, so a pin can't fall out that way. In the test piece, a pin stayed in the gripping hole when I shook it hard.

**The latch needed a bigger lip.** The latch hangs from one pin and hooks under another. A small lip has to snap past the second pin.

![Section of the latch: a 2 mm arm hanging from the pivot pin, with a hook under the catch pin 18 mm below and a 0.9 mm lip behind it.](media/latch-section.svg)

*Drawn from the latch file, with the pins where they sit when it's closed.*

| Lip | Result |
| --- | --- |
| 0.5 mm | Snapped on and held when shaken, but opened too easily |
| 0.7 mm | Printed to compare with the 0.9 mm one |
| **0.9 mm** | **The one I chose** |

**Play in the pin holes counts against the latch.** It hangs a little low on its pin, and that used up part of the lip. I made its hole smaller, 3.5 mm where the hinges have 3.7 mm, and raised the hook to make up for it.

## How it was checked

- The three radios and the charger fit, the lid closes over them, and I'm happy with how it all fits.
- The shake test was on the latch test plate with the 0.5 mm lip. I didn't record one with the finished box loaded, so test yours over something soft before you carry it around.
- I don't know how the latch will wear. The strain in the arm should stay under 1%, but that is an estimate and not a measurement. It's a small part to print again if it wears.

The CAD model was made with AI help. My son came up with the concept. I measured the radios, chose the latch and tested the prints. Claude built the Fusion model from that with a Python script.

## Files

| File | Format | What it is for |
| --- | --- | --- |
| [walkie-talkie-box-tray.3mf](files/walkie-talkie-box-tray.3mf) | 3MF | The tray |
| [walkie-talkie-box-lid.3mf](files/walkie-talkie-box-lid.3mf) | 3MF | The lid, with the logo and text |
| [walkie-talkie-box-lid-one-colour.stl](files/walkie-talkie-box-lid-one-colour.stl) | STL | The lid as one solid, for a one-colour printer |
| [walkie-talkie-box-lid-black.stl](files/walkie-talkie-box-lid-black.stl) | STL | The black part of the lid. Load it together with the white part, as one object |
| [walkie-talkie-box-lid-white.stl](files/walkie-talkie-box-lid-white.stl) | STL | The white artwork, for the black part |
| [walkie-talkie-box-latch.3mf](files/walkie-talkie-box-latch.3mf) | 3MF | The latch, with the 0.9 mm lip |
| [walkie-talkie-box-fit-test.3mf](files/walkie-talkie-box-fit-test.3mf) | 3MF | One pocket, to try a radio in |
| [walkie-talkie-box-pin-and-logo-test.3mf](files/walkie-talkie-box-pin-and-logo-test.3mf) | 3MF | The two pin holes, and a small sample of the white artwork |
| [walkie-talkie-box.f3d](files/walkie-talkie-box.f3d) | Fusion | The whole design, to edit. The test pieces and stand-ins for the radios are in it too, hidden |
| [walkie-talkie-box-tray.step](files/walkie-talkie-box-tray.step) | STEP | The tray, to edit in any CAD program |
| [walkie-talkie-box-lid.step](files/walkie-talkie-box-lid.step) | STEP | The lid, with each white piece as its own solid |
| [walkie-talkie-box-latch.step](files/walkie-talkie-box-latch.step) | STEP | The latch |

Print from the 3MF or STL files, which are already the right way up. You only need one version of the lid. I printed mine from the 3MF, and the STL lids have only been checked in the slicer. The STEP parts sit the way they do in the closed box, so the lid and latch would need turning first.

I also posted the box on [Printables](https://www.printables.com/model/1981804-box-for-three-motorola-t210tp-walkie-talkies), [MakerWorld](https://makerworld.com/en/models/3938135-box-for-three-motorola-t210tp-walkie-talkies) and [Thangs](https://thangs.com/designer/sjcundy/3d-model/Box%20for%20Three%20Motorola%20T210TP%20Walkie-Talkies-1689612).

![Closed black box from above, with the white logo, WALKIE-TALKIES and Motorola TALKABOUT T210TP on the lid.](media/lid.webp)

*The lid, before the latch went on.*

The 3MF, STL and STEP files only fit this radio. For a different one, open the Fusion file and change these parameters:

| Parameter | Now | What it is |
| --- | --- | --- |
| `wt_rad_l` | 112.5 mm + `wt_ant_l` | Radio length. Change the 112.5, which is the body without the antenna |
| `wt_rad_w` | 54.5 mm | Radio width |
| `wt_rad_t` | 32 mm | Radio thickness |
| `wt_ant_l`, `wt_ant_w`, `wt_ant_t` | 53.5, 15 and 14 mm | Antenna length, width and thickness |
| `wt_ptt_0`, `wt_ptt_1` | 40 and 94 mm | Where the button recess starts and ends, from the end away from the antenna |

The model was tried with a radio 55 mm wide and 33 mm thick, and every part resized without errors. I haven't printed a resized box, so print the fit test first. The lid text stays where it is when the box changes size, so check that too.

This is a home project and Motorola has nothing to do with it. The names on the lid only say what's in the box. The write-up, photos and files are mine and licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). That doesn't cover Motorola's names.
