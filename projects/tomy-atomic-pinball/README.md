# Tomy Atomic Arcade Pinball restoration and USB-C power

I found my childhood Tomy Atomic Pinball game in the garage. I wanted to clean it up and get it working so my kids could play it. By September it was back in play on USB-C with a removable adapter that used the original battery contacts.

Tomy first released Atomic Arcade Pinball in 1979. Mine has a cream cabinet and the early five-battery power arrangement. The underside is moulded with “©1979 TOMY” and “MADE IN JAPAN.” I haven’t found a separate manufacturing date for my unit. [Fall Inside a Hole’s model history](https://www.fallinsideahole.com/collections/other%20toys/atomic%20arcade%20pinball/atomicarcadepinball.html)

> **Retrospective.** I worked on the game from July to September 2026 and used my restoration and bench notes to write this up.

![The restored game from above, with the full playfield, scoreboard and new bilingual instruction label.](images/finished-overview.webp)

*The game on December 20, 2026, after the restoration. The bilingual instruction label is in place below the playfield.*

If you’re at the bench with an early five-cell game, start with the [original wiring and repair reference](docs/original-wiring-and-repair.md). For the power conversion, the [USB-C adapter guide](docs/usb-c-adapter-wiring.md) has the connections, the two board views and the checks I’d run before plugging it in.

![The game before the restoration, with a scuffed and hazy cover, dirty plastic and an empty label recess.](images/before.webp)

*July 22, 2026, before I started. The cover is hazy, the cabinet is dirty and the front label is missing.*

## Applies to

- **Game:** Tomy Atomic Arcade Pinball, the early version with five D cells: four in one group and one on its own.
- **Not the later four-cell game.** It has a different power arrangement, so the adapter wiring here doesn't suit it. The cleaning, rubber and door repair still help.
- **How to tell:** look in the battery compartment. Mine has two long channels for the four cells and a separate slot for the fifth.

## Tools I used

- **Electronics.** An AstroAI multimeter is listed in my bench notes. I used two separate bench supplies for the power test and hand soldering tools for the lamp leads and perfboard. [Electronics tools](../../tools/README.md#electronics) · [Tracing low-voltage wiring](../../bench/tracing-low-voltage-wiring.md) · [Hand soldering a wire to a board](../../bench/hand-soldering-wire-to-board.md)
- **Printed parts.** I kept a Bambu Studio plate with an X1 Carbon profile for the legs and spare door. [Modelling and 3D printing tools](../../tools/README.md#modelling-and-3d-printing) · [Test-fitting a printed part](../../bench/test-fitting-printed-parts.md)
- **Front label.** I printed it on waterproof printable vinyl with my Canon TS9521C inkjet and cut it with Cricut Print Then Cut. [Cricut and vinyl tools](../../tools/README.md#cricut-and-vinyl)

## Opening the game and tracing the mechanism

The cover was scuffed, the battery door was cracked and the front instruction label was missing. The game needed replacement legs and new rubbers. I also wanted to see how the original wiring worked before deciding where a USB adapter should connect.

With the batteries out, the order that makes sense is to expose the head, lift the clear cover and playfield, then photograph the gear and wire positions before separating the assemblies. Check how the cover is fastened on your version before lifting it. Jeff’s teardown shows the order on his later four-cell game. [Jeff’s teardown and repair notes](https://www.jeff-z.com/pinball/toys/atomic/atomic.html)

One motor drives the bumper and scoring mechanisms. When the ball moves a detector, the shaft powers the bumper’s kick and the scoring linkage advances the reels. A set of contacts also triggers the sound. The lamp flashes from a separate gear-driven contact. That lets you follow a fault from the mechanism to its contact and then to the lamp or sound board. [Pin-table patent](https://patents.google.com/patent/GB2063077A/en)

![Inside of the game with three round bumpers beside a long white drive shaft, and the motor below.](images/mechanism-before.webp)

*July 22, 2026, with the playfield off and everything still in place. The small motor near the bottom turns the grey gear and the long white shaft.*

## Cleaning the cabinet and clear cover

My cleaning notes list warm soapy water, isopropyl alcohol and ultrasonic cleaning for suitable parts. I didn’t record which method I used on every piece. At reassembly I treated the electrical connections with DeoxIT D5, used 303 Aerospace Protectant on the plastics and lubricated the gears with Super Lube 92003.

I polished the clear cover with every step in the Novus 7100 kit. The yellowed plastic was a separate job. I washed it in soapy water, applied Sole Sauce, left it outside in the sun for most of the day, and finished with the 303 once it was good enough. Don't use a yellowing treatment on clear plastic. Scratches, haze and a colour change call for different checks.

On clear plastic, start with the finest polish that changes the mark. For heavy scratches, NOVUS goes No. 3, then No. 2, then No. 1. For light haze, start at No. 2 and finish with No. 1. Use a clean cloth for each one and work by hand, because the heat from a power buffer can distort plastic. My notes from before the job set out the same order. I used every step in the kit, but I didn't log the sequence. Look across the surface in reflected light and through it with a light behind it before choosing a treatment. I haven’t identified the cover’s material, and some scratches are still there. [Hand polishing clear plastic](../../bench/polishing-clear-plastic.md) · [Reducing yellowing on plastic](../../bench/retrobright-plastic.md)

## Repairing the battery door, printing legs and fitting rubbers

I repaired the original battery door from the inside with a fillet of cyanoacrylate glue and baking soda. I put the repaired door back on and kept a printed spare. If you repair the original, check that the added material clears the battery compartment and that the door still slides and seats.

![The repaired battery door closed, with the old crack line and the USB cable emerging from the opening.](images/repaired-door-cable-exit.webp)

*December 20. The original door slides back into place over the adapter. The old crack line is still visible on the outside.*

The saved Bambu Studio plate contains two copies of the v2 leg and one spare battery door. It has an X1 Carbon profile with a 0.4 mm nozzle, 0.20 mm layers, four walls, 15% infill and supports enabled. The three parts are assigned to the PETG HF profile in the file. Those are the saved settings. I can’t confirm from the file alone that I used that profile for the installed legs. Trial-fit one leg in the socket before printing the pair. [Print files and mechanical notes](docs/original-wiring-and-repair.md#mechanical-references)

- **Legs.** The saved plate uses `tomy_pinball_leg_2.stl`. I remember getting it from Printables, but my download record says Thingiverse. I haven't found the listing or the designer.
- **Spare battery door.** The same plate uses `AtomicPinballBatteryCover.stl`, which matches the name and dimensions of 6mmbrx’s Cults3D model. [Tomy Atomic Pinball Battery Cover by 6mmbrx](https://cults3d.com/en/3d-model/game/tomy-atomic-pinball-battery-cover)

![Underside of the game with two orange printed legs fitted and a USB cable coming out of the battery door.](images/legs-fitted.webp)

*December 20, 2026. Both printed legs are at the top of this photo, with the USB-C cable coming out of the battery door.*

The original flat rubber band sat across two 6.5 mm posts spaced about 45 mm centre to centre. The caliper read 51.6 mm across the outside of both posts, and I took off the width of one. The old band was about 13.5 mm wide and 1.5–1.6 mm thick. The 1½-inch inside-diameter flipper rubbers I ordered from the measurements were too large. I fitted 1-inch inside-diameter replacement rings, one on each side of the playfield.

The path around both posts is about 111 mm. A 1½-inch ring is about 120 mm around, so it hangs loose by about 9 mm. A 1-inch ring is about 80 mm around and stretches about 39%. That one fits. Next time I’d trial-fit a ring and check both tension and coverage before ordering a set. [Original band measurements](docs/original-wiring-and-repair.md#mechanical-references)

![A single orange rubber ring stretched around two clear posts on the playfield.](images/replacement-rubber.webp)

*December 20. The 1-inch ring installed across its two posts.*

## Recreating the front instruction label

I made a replacement label, printed it on waterproof printable vinyl and cut it with my Cricut. Both the Cricut preview and the Print Then Cut export show the two-column English and French layout visible on the installed label. The printed artwork is approximately 112 × 22 mm at the PDF’s actual size. The US Letter sheet also has the Cricut registration marks. For a similar label, check a plain-paper proof at actual size against the recess before using the vinyl. [Cricut’s waterproof sticker instructions](https://help.cricut.com/hc/en-us/articles/8417544350871-Printable-Waterproof-Sticker-Set-Instructions)

## Tracing and repairing the original wiring

![The original wiring laid out on the bench: the sound board and speaker, the switch, the brass battery contacts, the motor and the two contact assemblies.](images/original-wiring.webp)

*July 22, 2026. The board, switch, motor and contacts out of the game. The red motor lead and the board’s black return share one brass contact.*

I used continuity checks to follow the original harness and recorded it in a worksheet. I labelled the resistors, capacitors and transistors on Figure 15, then coloured the wires on Figure 16 to match my game. The blue pair goes to the tone contact, yellow and white go to the speaker, and the single cell’s red lead goes to the sound-board supply. The [original wiring and repair reference](docs/original-wiring-and-repair.md) has the full wire-to-terminal table, board values and notes about where the records disagree. The [connections workbook](files/Atomic%20Pinball%20Electrical%20Connections.xlsx) has the same trace and the parts on the sound board. [Original electrical drawings, Figures 15 and 16](https://www.jeff-z.com/pinball/toys/atomic/drawingbig-05.jpg)

I resoldered the two white lamp wires using my worksheet’s mapping to PCB_5B and PCB_6. The lamp worked after reassembly. Both wires are white, so trace each from the lamp to its pad if you’re repairing loose wires. The closeout records the working repair and leaves the physical pad mapping unverified.

## Bench testing and building the USB-C adapter

The four cells in the main group are arranged as two series pairs in parallel for about 3 V. The separate fifth cell supplies 1.5 V. The game joins the two in series when a contact closes, so the sound board sees about 4.5 V. I caught a mistake in my plan before building the adapter. Setting the smaller supply itself to 4.5 V would have put 7.5 V across the sound board when the contact closed.

I tested the game with two bench supplies set to 3 V and 1.5 V, with the returns separate. For the adapter I split the 5 V USB-C input into two feeds.

```text
5 V USB-C breakout
  ├── 3 V buck converter ──────────────────── D2+ / D2−
  └── isolated DC-DC module ── 1.5 V buck ── D1+ / D1−

Inside the game, the original contact joins D1− to D2+.
With the contact closed, D1+ to D2− is about 4.5 V.
```

Both inputs of the 1.5 V buck come from the isolated side. This lets its return rise to the main branch’s 3 V when the game joins them. If both bucks shared USB ground, that same contact would short the main output. Check each output across its own pair with the game disconnected. Once the game is running, check the board supply across D1+ and D2− when the contact closes. [Module selection, probe points and troubleshooting](docs/usb-c-adapter-wiring.md)

### Why the current rating matters

An earlier attempt to run the game from a 700 mA AC adapter failed. My notes put that down to the motor. A motor draws a surge of current as it starts, well above what it uses once it's turning. If the supply can't deliver that surge, its voltage drops and the game won't run, even though the voltage looks right with nothing connected.

So choose the 3 V converter and the USB supply by the current they can give at startup, with room to spare. I never measured the motor's surge or running current, so I can't give you a number. Measure yours on a bench supply first. I didn't record the makes and ratings of the adapter’s modules.

### Power it up in this order

This is the order from my test plan, with the checks I'd want on a repeat build. My notes only record that the test passed.

1. Take the batteries out and unplug everything.
2. Check that the two supply returns aren’t joined to each other.
3. Set one bench supply to 3 V and the other to 1.5 V, each measured across its own outputs with the game disconnected.
4. Set the current limit on both to 0.1 to 0.2 A.
5. Connect 3 V to the four-cell contacts and 1.5 V to the single-cell contacts. Keep the returns separate.
6. Switch on and raise the current limit a little at a time. If it stays at the limit and the motor doesn’t turn, switch off and look for a short or a stuck gear.
7. Try the scoring, bumpers, sound and lamp. Write down the current at startup and while it runs.
8. Swap in the USB-C adapter only after the game passes on the bench supplies, and use those readings to check its rating.

![Empty five-cell battery tray with yellow, red, white and black clip leads on its contacts.](images/clip-leads-on-battery-contacts.webp)

*August 1, 2026. Clip leads on the battery contacts. For the single cell, red is on + and white is on −. For the four cells, yellow is on + and black is on −.*

### How I wired the finished board

I assembled the adapter on perfboard. On the component side, the two adjustable D-SUN boards are on the left, the red USB-C breakout is on the right, and the black module is between them. The insulated jumpers on top and the links between pads underneath make up the physical wiring. The [adapter guide](docs/usb-c-adapter-wiring.md#reading-the-finished-board) shows both sides, with a table of the links on each.

![Component side of the finished adapter, showing both converter boards, the USB-C breakout and the wire jumpers.](images/adapter-component-side.webp)

*December 20. The brown jumper runs across the top. The two orange jumpers cross the middle, and black leads leave the two converter boards on the left.* [Open the component-side photo](images/adapter-component-side.webp)

The [board photo guide](docs/usb-c-adapter-wiring.md#reading-the-finished-board) identifies visible jumpers and solder links by their pad markings. The photos show how I assembled the board. Which adjustable board supplies each rail and where the hidden leads terminate still need a physical trace.

### Fitting the adapter in the battery compartment

The perfboard fits alongside the wired dummy battery shells in the original compartment. My notes call them C-cell shells, which are smaller than the D cells the game takes. The USB cable exits through the opening in the repaired battery door.

![The finished USB-C adapter and translucent dummy battery shells in the open battery compartment.](images/adapter-installed.webp)

*December 20. The board sits beside the dummy shells, with the USB-C lead plugged into the breakout.*

## Back in play

The game passed the two-supply bench test and ran on the USB-C adapter after reassembly. The replacement legs and rubber fit, and the repaired battery door went back on. I recorded those results on September 2.

For a similar repair, check ball return and launch, both flippers, the bumpers, score advance and reset, the sound and the lamp individually. It’s worth recording voltages under load alongside the supply settings. My notes give the supply settings, with no separate readings for board voltage or motor startup.

## Where I stopped

The front label has already started to lift. That’s an easy fix. If I redid the labels, I’d replace the front one, make one for the top and try the combination I used on my MR2 T-top bags. I printed those decals on Koala waterproof inkjet paper and backed them with 3M 468MP transfer adhesive. I’ll cover the bag decals in a separate article.

I’d also spend more time polishing the clear cover and repairing the damaged plastic. I hardly notice the scuffs in person. They still show along the left side when the light catches the cover at the right angle. [Finished playfield photo](images/finished-overview.webp)

I could have replaced the original electronics with a custom PCB or soldered the USB-C adapter directly to the existing connectors. I’m happy with the removable adapter. To go back to batteries, I can unplug it, lift it out and put the cells back in. I like that it still looks and feels like the game I grew up playing, wear and all. Seeing my kids play it made the work worthwhile.

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Atomic Pinball Electrical Connections.xlsx](files/Atomic%20Pinball%20Electrical%20Connections.xlsx) | Excel | July 24, 2026 | My wiring trace and the sound board parts, on two sheets |
| [harness-connections.csv](files/harness-connections.csv) | CSV | 2026 | The wiring table from the reference page |
| Legs and spare battery door: the saved plate, tomy_pinball_leg_2.stl and AtomicPinballBatteryCover.stl | Bambu project and STL | July 22, 2026 | Left out: third party. The models aren’t mine. The door is [6mmbrx’s on Cults3D](https://cults3d.com/en/3d-model/game/tomy-atomic-pinball-battery-cover). I haven’t found the listing for the leg |
| Marked-up patent drawings | JPG | July 23, 2026 | Left out: third party. My labels are on Tomy’s drawings. Use the [clean copy](https://www.jeff-z.com/pinball/toys/atomic/drawingbig-05.jpg) with the workbook |
| Front instruction label | PDF | 2026 | Left out: third party. I laid it out, but the wording and design follow Tomy’s original label. See the [manual scan](https://www.jeff-z.com/pinball/toys/atomic/atomicpinballmanualbig-01.jpg) |

## Not recorded

- The current the game draws, at startup or while running.
- The value of C5 on the sound board. It has no marking, and 100 pF is an estimate.
- Which pad each white lamp wire belongs to. The lamp works with the mapping I used.
- How long each polishing step took, and whether I sanded.
- The type of plastic in the cover and the cabinet.

## References

- [Fall Inside a Hole’s Atomic Arcade Pinball history](https://www.fallinsideahole.com/collections/other%20toys/atomic%20arcade%20pinball/atomicarcadepinball.html) covers the 1979 introduction and later versions.
- [Jeff’s Pinball Pages](https://www.jeff-z.com/pinball/toys/atomic/atomic.html) has the manual, teardown, repair notes and five-battery drawing. Jeff’s own game is a later four-battery version.
- [Pin-tables, GB2063077A](https://patents.google.com/patent/GB2063077A/en) shows the original electrical design in Figures 15 and 16.
- [My original wiring and repair reference](docs/original-wiring-and-repair.md) brings together the marked-up patent figures, stock wiring worksheet, sound-board values and repair files.
- [My adapter wiring and bench checks](docs/usb-c-adapter-wiring.md) covers the converter branches, module selection, probe locations and troubleshooting.

See [credits and upstream sources](CREDITS.md) for the manual, drawings and replacement-part listing.
