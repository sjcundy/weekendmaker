# 1991 MR2 dash LED conversion: bulb list, sockets and polarity

I changed the dash lamps in my 1991 Toyota MR2 Turbo from bulbs to LEDs. The gauge cluster was running on LEDs by October 18, 2025. Nothing had failed. In May 2026 I noticed three places still had bulbs (cigarette lighter, hazard switch and heater controls), and I changed those while the dash was apart that July. The factory dimmer still controls them, and I kept it after comparing it on the bench with one I built.

The most useful things to have before starting are a list of the lamps on the dimmer, the socket each one uses and which wire is positive. Those are below. My own records disagreed in a few places, so I checked them against the Toyota wiring diagrams and marked what is still unsettled.

![MR2 gauge cluster lit at night, with green odometer lighting and red and blue indicator lamps.](media/cluster-lit.webp)

*November 15, 2025. The cluster lit on LEDs with the surrounding trim still off.*

## Applies to

- **My car:** 1991 MR2 Turbo (SW20 chassis), Canadian model, manual gearbox, aftermarket radio.
- **Wire colours and pins:** from the 1991 Toyota wiring diagrams. Other years, automatics and US cars can differ. The US clock light and the automatic shift indicator are examples.
- **How to tell yours matches:** the dimmer plug has three blades with green, white-black and green-orange wires.

## Which lamps are on the dimmer

![Diagram of the MR2 dimmed lamp circuit with green feed, green-orange return and a three-pin dimmer.](media/dimmed-lamp-circuit.webp)

*The dimmer is on the ground side of the lamps. Every lamp gets full battery voltage on the green wire.*

| Lamp | Socket | Quantity | Toyota bulb | Feed (LED +) | Return (LED −) |
| --- | --- | ---: | --- | --- | --- |
| Gauge backlight | T10 wedge (194), 3.4 W, green cap | 4 | 83109-24020 | Meter B8, green | Meter B9, to dimmer |
| Heater and A/C panel | T4.2 neo-wedge, 1.4 W, green | 2 | 90981-11014, see the note under this table | Connector A pin 1 and B pin 18, green | A pin 4 and B pin 8, green-orange |
| Ashtray | T4.2 neo-wedge, 1.4 W, clear | 1 | 90981-11014 | Pin 1, green | Pin 2, green-orange |
| Cigarette lighter | T3 neo-wedge, 1.4 W, green | 1 | 84999-10250 | Pin 2, green | Pin 1, green-orange |
| Hazard switch | Likely 3 mm | 1 | Not listed in my records | Pin 2, green | Pin 3, green-orange |

**Heater and A/C panel:** my panel has two lamps. Wiring diagram page 90 draws one on each connector and the overall diagram draws four, so count the holders in yours. My workbook gives bulb 90981-11014. The parts list gives 84999-10090, two of them. Match the base to your old bulb before ordering.

The factory radio and the fog light switch also return through the dimmer where they are fitted. In my workbook the bulbs above, without the hazard lamp, add up to about 19 W.

**Not on the dimmer:** the warning lamps, turn signals, high beam, low fuel light and ignition cylinder light. They have their own feeds, so they run at full brightness at any knob position. That matters if you find a white LED too bright behind a warning lens. The dimmer won't help.

## Dimmer pins

| Dimmer pin | Wire | What it does |
| ---: | --- | --- |
| 1 | G, green | Battery voltage from the taillight relay (15 A TAIL fuse) |
| 2 | W-B, white with black | Ground |
| 3 | G-O, green with orange | Return from all the dimmed lamps |

One sheet of the diagrams labels the short wire from the meter to pin 3 as green instead of green-orange. Go by the pin number there.

My workbook gives the dimmer as part 84119-60010. The parts list gives 84119-17010, replaced by 84119-60020. Ask the dealer with your chassis details.

![Cream three-blade dimmer connector behind the MR2 dash trim, with the knob on a cutting mat.](media/dimmer-connector.webp)

*October 11, 2025. The dimmer's three-blade connector and its knob.*

## Gauge cluster pins

These are the lamps in the meter by position. The repair manual and the wiring diagrams use different letters for the same three connectors, so I list both.

| Lamp | Type | Power, repair manual (wiring diagram) | Other side, repair manual (wiring diagram) |
| --- | --- | --- | --- |
| **Gauge backlight, 4 lamps** | T10 | B8 (A8) | B9 (A9), dimmed |
| Low fuel | T10 | B5 (A5) | A8 (C8) |
| Cruise | T5 | B5 (A5) | A11 (C11) |
| Brake | T5 | B5 (A5) | A9 (C9) |
| Cooling fan | T5 | B5 (A5) | A10 (C10) |
| Seat belt | T5 | B5 (A5) | A7 (C7) |
| Door | T5 | A5 (C5) | A4 (C4) |
| Right turn | T5 | B11 (A11) | B1 (A1) |
| Left turn | T5 | B12 (A12) | B1 (A1) |
| High beam | T5, see the note under this table | C10 (B10) | B1 (A1) |
| Check engine | T5 | B5 (A5) | C8 (B8) |
| ABS | T5 | B5 (A5) | C9 (B9) |
| Alternator | T5 | C6 (B6) | C7 (B7) |
| Low oil pressure | T5 | B5 (A5) | C3 (B3) |
| Oil level | T5 | B5 (A5) | C4 (B4) |

**High beam:** the pinout shows a T5 position. My workbook lists a clear T10, 99132-12034, but the pinout's fifth T10 is low fuel. Look at the holder.

![The whole back of the MR2 gauge cluster on a cutting mat, with its green circuit sheet, lamp holders and three wide connectors.](media/cluster-back-whole.webp)

*October 10, 2025. The whole back of the meter, out of the car. The black twist-in parts are lamp holders.*

![Back of the MR2 gauge cluster showing two large and five small twist-in lamp holders on the printed circuit.](media/cluster-back.webp)

*November 15, 2025. Part of the back of the meter. The two larger twist-in holders are beside a group of five small ones.*

## LEDs I bought

This is what I ordered for the job. The sizes match the sockets above, but I didn't write down which LED went into which holder. Unless I say otherwise below, treat the last column as the socket it fits, not as proof it's in my car.

| LED | Colour | Pack | Ordered | Fits |
| --- | --- | ---: | --- | --- |
| [YONGMING T3 neo-wedge](https://www.amazon.ca/dp/B09L4H1ZJW) | Green | 10 | Oct 10, 2025 | Cigarette lighter, ignition cylinder |
| [WLJH T4.2 neo-wedge, 3030 chip, 10 mm base](https://www.amazon.ca/dp/B07LCLMN6S) | Green | 10 | Oct 10, 2025 | Heater panel, ashtray |
| [WLJH T4.2 neo-wedge](https://www.amazon.ca/dp/B07LCMH75R) | White | 10 | Oct 10, 2025 | Same sockets. I used green in the heater panel and ashtray. |
| [EverBright T10 (194), five 5050 chips](https://www.amazon.ca/dp/B00JDL96SY) | Green | 20 | Oct 10, 2025 | Gauge backlight |
| [EverBright T10 (194)](https://www.amazon.ca/dp/B00JDL96TI) | White | 20 | Oct 10, 2025 | Low fuel |
| [WLJH T5 (74)](https://www.amazon.ca/dp/B07S7D16CH) | White | 20 | Oct 10, 2025 | Meter indicators |
| [WLJH T5 (74)](https://www.amazon.ca/dp/B07S8BTXC9) | Green | 20 | Oct 18, 2025 | Turn signals or other green indicators |

The heater panel, cigarette lighter and ashtray LEDs in the car are green. I remember those. I don't remember the hazard lamp, but I think it was the smaller type. That agrees with the 3 mm LED holder I used for the hazard position on the test fixture, so 3 mm is likely.

**Ignition cylinder:** my workbook gives bulb 84999-10250 (T3) and the parts list gives 90981-11014 (T4.2). Match the old bulb.

![Green neo-wedge lamp, green lamp on two long metal legs, grey lamp holder and a small bare bulb.](media/led-beside-bulb.webp)

*October 18, 2025. Parts from one of the switch or console lamps. Some holders carry the lamp on long legs, so check yours before ordering a wedge type. I didn't note which location this was.*

### Green or white behind the gauges

![MR2 gauge cluster held in the hand, with the tachometer side lit green and the speedometer and fuel gauge lit white.](media/green-and-white.webp)

*October 18, 2025. Green LEDs on the left and white on the right, before the cluster went back in.*

This is the easiest way to choose a colour. White LEDs make the speedometer markings look white with a blue tint, and the orange mph ring stands out. Green looks close to the heater controls beside it. I went with green.

![MR2 dash at night with green gauges, green heater controls and a bright green ashtray, with the trim off.](media/dash-at-night.webp)

*November 3, 2025. Green gauges beside the heater panel and the ashtray, with the trim still off.*

## Changing the lamps

My notes record the result and not each move. The removal steps here come from the 1991 Toyota repair manual, page BO-67, and are marked as reference. The LED steps are general practice.

1. **Check the lamps before taking anything apart.** Turn on the parking lights and turn the dimmer through its full range. Note any lamp that is out, so you don't blame the LED later.
2. **Disconnect the battery negative terminal.** The lamp feeds are live behind the panels whenever the lights are on.
3. **Remove the centre panel.** *Reference:* pull out the ash receptacle box, remove two screws, then pry the centre cluster finish panel off its six clips and unplug it. Tape the screwdriver tip first.
4. **Remove the cluster panels.** *Reference:* pull off the dimmer knob, remove the nut and one screw, then pry off that finish panel (two clips) and unplug it. The next panel has two screws and two clips.
5. **Take out the meter if you are changing cluster lamps.** *Reference:* remove its screw, then the connectors and meter bracket. The lamp holders twist out of the back.
6. **Reach the heater panel, ashtray and lighter lamps.** *Reference:* the factory radio has four bolts and the heater control has four screws. Let the heater control hang on its cables. The ash receptacle retainer has one screw.
7. **Match each lamp to its replacement.** Compare the base and the overall length with the bulb you removed. T3 and T4.2 neo-wedge lamps look alike and differ in base size.
8. **Fit the LED with + on the green side and − on the green-orange side.** A bulb works either way and an LED doesn't. If an LED stays dark, turn it 180° in its holder and try again before suspecting the wiring.
9. **Test before refitting the trim.** Reconnect the battery and the panel plugs, turn on the parking lights and check every lamp. Then turn on the ignition to check the warning lamps, and run the dimmer through its range.
10. **Refit in reverse order.** BO-67 gives no torque values for these screws. Snug them by hand, since the plastic is old.

If a lamp stays dark both ways around, check for battery voltage on its green wire with the parking lights on. If the green wire is good, check the green-orange path to dimmer pin 3. The [low-voltage tracing procedure](../../bench/tracing-low-voltage-wiring.md) covers the method.

## Why LEDs can misbehave on a dimmer

A bulb dims smoothly as its voltage falls. An LED has a minimum operating voltage, so on a dimmer made for bulbs it can cut out early or flicker near the bottom of the range. LEDs of different types can also drop out at different points. That was my reason for designing a replacement dimmer.

I had described the factory dimmer as a series resistor. The one I opened isn't. There is a small knob control on a ribbon cable to a circuit board, with a hybrid circuit and a power transistor marked K972.

![Factory MR2 dimmer opened up, with the knob control joined by a ribbon cable to a circuit board marked 613256.](media/dimmer-inside.webp)

*October 11, 2025. The knob control at the top connects to the board through a ribbon. The blade at the bottom is one of the three connector pins.*

![Close view of the dimmer board with a power transistor marked K972, capacitors and an upright hybrid circuit.](media/dimmer-board.webp)

*The power transistor is marked K972, which I read as a 2SK972 MOSFET.*

That may be why it handles LEDs well. I haven't put a scope on it to see how it controls the lamps.

## What the bench comparison found

On December 16, 2026 I ran the factory dimmer against my own PWM design on a full LED dash mockup at 12 V.

| | Factory dimmer | My REV0.2 PWM dimmer |
| --- | ---: | ---: |
| Knob travel, in flats of the mounting nut | 4.5 | 5 |
| Supply current, fully down | 0.024 A | 0.023 A |
| First point where I recorded light | 0.5 flats, 0.104 A | 1.5 flats, 0.089 A |
| Supply current, fully up | 0.562 A | 0.575 A |

The factory dimmer lit the LEDs earlier in the knob travel, so I kept it. The first-light figures are only the first positions I sampled with the lamps lit. The [dimmer article](https://github.com/sjcundy/weekendmaker/blob/main/projects/mr2-dimmer/README.md) has the full comparison and the board design.

The mockup had 21 lamps on the dimmed wire: 11 T5, 5 T10, 2 for the heater panel, and 1 each for ashtray, hazard and lighter. The wiring diagrams show that the T5 indicators and the fifth T10 aren't on that wire in the car. The real dimmed load is therefore smaller than the one I tested. The comparison is still fair because both dimmers ran the same load, but the currents aren't the car's.

## Where the records disagree

| Question | What each source says | What I would go by |
| --- | --- | --- |
| How many dimmed lamps? | Mockup notes: 21. Wiring diagrams: the four gauge lamps, heater panel, ashtray, lighter and hazard switch. | 9 in my car |

## How it has held up

I marked the lighting, polarity and no-flicker checks complete in the car when I closed the job on July 20, 2026. I didn't write down the dimmer setting or whether the engine was running.

A useful check at night is to run the engine with the headlights on and turn the dimmer slowly from minimum to your usual setting. Look for shimmer, lamps that drop out before the others, and a minimum that is still too bright. Repeat with the blower and rear defroster on. If the dimmer itself is suspect, Toyota's test on page BE-62 uses a 3.4 W bulb between pins 1 and 3 with battery positive on 1 and negative on 2. The bulb should be out with the knob fully counterclockwise and get brighter as it turns clockwise.

LEDs don't have a service interval. Repeat the sweep whenever the dash is apart or a lamp looks different from its neighbours.

## Tools

Small screwdrivers with the tips taped, a [multimeter](../../tools/automotive.md) and a phone to photograph each connector before unplugging it. For checks beyond a dark lamp, see [measuring and troubleshooting electronics](../../bench/electronics-measurement-and-fault-finding.md).

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [mr2-dash-lamps.xlsx](files/mr2-dash-lamps.xlsx) | Excel | Copy made December 21, 2026 | My bulb list, meter pinout, wire colour codes and the lamp, dimmer and trim lines from my parts list. These are the original entries, including the ones that disagree. |
| Toyota 1991 MR2 electrical wiring diagrams | PDF | Left out: third party | Illumination on printed pages 90 and 91, combination meter on 163 to 166. Toyota sells service information at [techinfo.toyota.com](https://techinfo.toyota.com/). |
| Toyota 1991 MR2 repair manual | PDF | Left out: third party | BO-67 dash removal, BE-49 meter circuit, BE-62 dimmer test. Also through [techinfo.toyota.com](https://techinfo.toyota.com/). |

The board files for the dimmer I tested belong with the [dimmer article](https://github.com/sjcundy/weekendmaker/blob/main/projects/mr2-dimmer/README.md).

## Not recorded

- Which LED went in each cluster holder, and the hazard lamp's size for certain.
- Which lamps, if any, needed turning around.
- Dimmer setting and engine state during the July 2026 flicker check.
