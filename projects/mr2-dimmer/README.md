# MR2 LED dash dimmer: my PWM board against the factory dimmer

I designed a small PWM dimmer for the dash lights in my 1991 Toyota MR2 Turbo. LEDs can flicker or cut out early on a dimmer made for bulbs, and I wanted one that would dim them smoothly. On December 16, 2026 I compared it with the factory dimmer on a bench mockup of the dash. The factory dimmer lit the LEDs earlier in the knob travel, so I kept it and stopped the project.

My board never went in the car. This article has the test results, the board files and what I would change before trying again.

![Line chart of supply current against knob travel for the factory dimmer and my REV0.2 board.](media/sweep.webp)

*The factory dimmer shows light sooner. The two are close at full brightness.*

## Applies to

- **Car:** 1991 Toyota MR2 Turbo (SW20), Canadian market, with LED dash lamps.
- **Dimmer plug:** three blades with green, white-black and green-orange wires.
- **Board:** REV0.2, bench tested only. It isn't approved for use in a car.

The lamps themselves are in [changing the dash lamps to LEDs](https://github.com/sjcundy/weekendmaker/blob/main/projects/mr2-dash-leds/README.md).

## Results

I used the flats on each mounting nut as position marks. The factory dimmer turns 4.5 flats and mine turns 5, so I also show the position as a percentage of full travel.

| Factory position | Travel | Current | | REV0.2 position | Travel | Current |
| ---: | ---: | ---: | --- | ---: | ---: | ---: |
| 0 | 0% | 0.024 A | | 0 | 0% | 0.023 A |
| **0.5, light seen** | 11% | 0.104 A | | **1.5, light seen** | 30% | 0.089 A |
| 1 | 22% | 0.152 A | | 2 | 40% | 0.168 A |
| 2 | 44% | 0.260 A | | 3 | 60% | 0.359 A |
| 3 | 67% | 0.386 A | | 4 | 80% | 0.512 A |
| 4 | 89% | 0.539 A | | 5, full | 100% | 0.575 A |
| 4.5, full | 100% | 0.562 A | | | | |

At full brightness my board drew 13 mA more, or about 2.3%. Near the start of the test the controller chip (U1) read about 30 °C and the MOSFET (Q1) about 24 °C on the surface, with little change as I turned the knob.

### What these numbers don't show

- **They aren't exact switch-on points.** They are the first positions where I wrote down that I saw light. Both dimmers were already well past first glow. Working back from the readings, I think REV0.2 starts at about 22% of travel.
- **Current isn't brightness.** The factory dimmer may draw some current of its own, and that is in its readings.
- **The bench load is larger than the car's.** The mockup has 21 lamps. My car has 9 on the dimmer. Both dimmers ran the same 21, so the comparison is fair, but the currents aren't what you would see in the car.
- **They don't prove there's no flicker in the car.** A clean 12 V bench supply can't show what an alternator does.

| Lamp | On the mockup | On the dimmer in my car |
| --- | ---: | ---: |
| T5 | 11 | 0 |
| T10 | 5 | 4 |
| Heater panel | 2 | 2 |
| Ashtray | 1 | 1 |
| Hazard switch | 1 | 1 |
| Cigarette lighter | 1 | 1 |
| **Total** | **21** | **9** |

The T5 lamps and the fifth T10 are warning and indicator lamps on other circuits. I counted them as dimmed when I built the mockup and found the mistake later in Toyota's wiring diagrams.

## Connections

The dimmer sits between the lamps and ground. The lamps always have 12 V on one side, and the dimmer controls the other. Don't connect a lamp from the dimmer output to ground.

| Factory plug | Wire | Purpose | REV0.2 terminal |
| ---: | --- | --- | --- |
| 1 | Green | 12 V | J1.1, VCC |
| 2 | White-black | Ground | J1.2, GND |
| 3 | Green-orange | Return from the lamps | J1.3, OUT |

| Knob terminal | Connects to |
| --- | --- |
| J2.1 | Ground side of the potentiometer |
| J2.2 | Wiper, the middle pin |
| J2.3 | +5 V side of the potentiometer |

Test pads: TP1 is the MOSFET gate, TP2 is +5 V, TP3 is ground and TP4 is the output.

## Parts, materials and tools

The board is 22 × 40 mm with 18 parts. A TL494 makes the PWM signal at about 20 kHz (design value) and a MOSFET switches the ground side of the lamps. The full list is in the [BOM](files/bom-rev0.2.xlsx).

| Reference | Part |
| --- | --- |
| U1 | TL494IDR PWM controller |
| U2 | MCP6001T-E/OT, buffers the knob voltage |
| Q1 | MPT075N10L MOSFET |
| D1, D2 | SS1060B and SMBJ18CA, for reversed polarity and voltage spikes |
| C1 | 100 µF, Panasonic EEEFT1V101AP |
| C2, C5 | 100 nF |
| C3, C4 | 10 nF |
| R1, R2 | 10 kΩ |
| R3, R4, R5, R6 | 22 Ω, 20 kΩ, 5.6 kΩ, 100 Ω |
| J1, J2 | KF350R-3.5-3P screw terminals |
| Off the board | Bourns 3310C-101-502L 5 kΩ potentiometer, and a 5 A fuse in the 12 V feed (planned for the car) |

![The finished REV0.2 board beside a bare one, with green screw terminals at both ends of the finished board.](media/finished-board-front.webp)

*December 22, 2026. The finished board on the left and a bare one on the right. J1 is at the top and J2 is at the bottom.*

![Schematic of REV0.2 with input protection, TL494 controller, knob buffer and output stage.](media/schematic-rev0.2.webp)

*REV0.2 schematic. The [PDF](files/schematic-rev0.2.pdf) is easier to zoom.*

![Both sides of the REV0.2 circuit board, with J2 and J1 at opposite ends and the WeekendMaker logo on the back.](media/board-rev0.2.webp)

*I drew this from the Gerber files. It isn't a photo.*

I used a stencil and solder paste, a hotplate, a soldering iron, a microscope, a bench supply with a current limit and a multimeter. The connecting wire is 20 AWG on J1 and 22 AWG on J2. My 18 AWG wire was too large for the terminals.

## Steps

### 1. Build the board

1. Solder the surface-mount parts first, with the stencil and hotplate.
2. Solder the screw terminals by hand.
3. Look at every joint under magnification. Check that D1's band faces VCC.

![The backs of the same two boards, with the soldered terminal pins on the left and empty holes on the right.](media/finished-board-back.webp)

*December 22, 2026. The backs of the same two boards. Only the screw terminals are soldered from this side.*

### 2. Check it with the power off

| Measure | My reading |
| --- | --- |
| J1.1 to U1 pin 12 | Connected |
| +5 V to ground | 3.9 kΩ |
| VCC to ground | About 500 kΩ and changing |

A changing reading on VCC is normal while the capacitor charges. A steady low reading needs to be found before you apply power.

### 3. Power it up with nothing connected

Set the supply to 12 V with a 0.10 A limit. Connect only J1.1 and J1.2.

| Measure | Expected | My reading |
| --- | --- | --- |
| Supply current | Under 50 mA | 3 mA |
| J1.1, U1 pins 8 and 12 | About 12 V | 11.96 V |
| TP2 | 4.75 to 5.25 V | 4.973 V |

![Bench supply display showing 12.00 V and 0.003 A.](media/first-power-up.webp)

*December 15, 2026. The display matches the first power-up reading.*

### 4. Connect the knob

I had the two outer leads reversed at first, so turning clockwise dimmed the LEDs. To get it right:

1. Turn the power off and disconnect the potentiometer.
2. Look at it from the shaft side and turn it fully counterclockwise.
3. Measure from the middle pin to each outer pin.
4. The outer pin with the **lower** resistance goes to J2.3. The other goes to J2.1.

Then turn the power on without a load and turn the knob from minimum to maximum. J2.2 went from 4.90 to 0.01 V and U1 pin 4 went from 3.28 to 0.02 V, both smoothly. The voltage falls as the lights get brighter.

### 5. Compare the two dimmers

Both dimmers were wired to the same 12 V and ground. An ON-OFF-ON rocker switch connected the lamp return to pin 3 of one or the other, so I could switch without moving wires.

1. Read the current with the switch in the middle, so you know what the fixture draws with no lamps on. I didn't do this and I should have.
2. Start each dimmer at minimum and note the current.
3. Move up in small steps and write down the current and whether you see light. **Record the dark positions too.**
4. Record the supply voltage, room temperature and time.

## What I tried and learned

- **I kept the factory dimmer.** On this bench it did the job, and it's already in the car.
- **My record of the factory dimmer was wrong.** I had it down as a simple variable resistor. When I [opened one](https://github.com/sjcundy/weekendmaker/blob/main/projects/mr2-dash-leds/README.md#why-leds-can-misbehave-on-a-dimmer) it had a circuit board with a power transistor.
- **Use the current datasheet.** The TL494 turns its output off above a certain voltage on pin 4. I designed around 3.0 V typical, and the current Texas Instruments datasheet (revision J) says 2.5 V. That moves the first light later in the travel.
- **Check the next design against the last test.** I drew a REV0.5 with a faster MOSFET turn-off. My target was first light by 15% of travel. Using the REV0.2 readings, REV0.5 works out to about 26 to 37%, so I didn't order it.
- **One fixed divider can't do both jobs.** I wanted the knob to be fully off at minimum with any TL494 and to light early with a typical one. It would need a trimmer or a resistor picked for each chip.

If I start again, the check that matters is in the car: at night, engine running, turning the factory dimmer slowly from minimum to the usual setting, then again with the blower and rear defroster on. If it doesn't flicker there, I don't need a new dimmer.

## Where the records disagree

| Question | What each source says | What I would go by |
| --- | --- | --- |
| Lamps on the dimmer | Mockup notes say 21. Toyota's wiring diagrams give 9 for my car. | 9 |
| Type of factory dimmer | My mockup notes call it a rheostat. The one I opened has a transistor circuit. | The one I opened |
| Board file dates | I ordered the boards on May 25, 2026. These exports are from June 10. The board is marked REV 0.2, May 15, 2026. | I believe they are the same design, but I haven't compared them with the order. Check them before you order boards. |

## Files

These are for study and for repeating the bench test. The board hasn't passed a full load, heat or in-car test.

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [schematic-rev0.2.pdf](files/schematic-rev0.2.pdf) | PDF | REV0.2, June 10, 2026 | Schematic |
| [gerbers-rev0.2.zip](files/gerbers-rev0.2.zip) | ZIP | REV0.2, June 10, 2026 | Board layers and drill files |
| [bom-rev0.2.xlsx](files/bom-rev0.2.xlsx) | Excel | REV0.2, June 10, 2026 | Parts with manufacturer and LCSC numbers |
| [placement-rev0.2.xlsx](files/placement-rev0.2.xlsx) | Excel | REV0.2, June 10, 2026 | Part positions for assembly |
| [netlist-rev0.2.tel](files/netlist-rev0.2.tel) | Text | REV0.2, June 10, 2026 | Connections, for checking the board |
| EasyEDA projects, REV0.2 and REV0.5 | EasyEDA Pro | Left out: third party, from the [EasyEDA library](https://pro.easyeda.com/) | They have library symbols, footprints and 3D models from other people inside. REV0.5 was never built. |
| Potentiometer 3D model | STEP | Left out: third party, [from Bourns](https://www.bourns.com/docs/Product-Datasheets/3310.pdf) | For the housing. The link is the datasheet. |

## Not recorded

- Supply voltage under load, room temperature and how long the test ran.
- What draws the 23 to 24 mA with the dash dark.
- PWM waveform, noise and temperature after a long run. I didn't have an oscilloscope.
- Hotplate temperature and time.
- A photo of the mockup.
- Whether the printed housing and knob adapter fit. I modelled them but didn't check them against the board.
