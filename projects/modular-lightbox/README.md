# 3D printed LED lightboxes with my own WLED controller board

I made a set of 3D printed lightboxes between December 2024 and February 2025. They share one enclosure design, so I could change the shape and artwork from one box to the next. Some use colour LED strips with a WLED controller I designed, and some use plain white LEDs. The finished boxes work, and the photos and clips below show five of them lit.

![Round Toyota emblem illuminated in yellow on a purple face.](media/figure-01.webp)

*December 11, 2024. Finished Toyota lightbox with colour lighting.*

## Applies to

| Item | Details |
| --- | --- |
| Enclosure | LightBox template v8, and the designs made from it (listed below) |
| Controller | My ESP8266 WLED board: PCB v39, schematic v21, 3D model v19. The silkscreen reads “WeekendMaker WLED Controller, 28V 3A Max, 11/2024”. |
| Supply | **12 V DC.** Some file names say 24 V. That is only an old name. |
| Colour strip | 5 V WS2812B addressable LEDs, about 40 at full white. [More with the brightness limited](#how-many-leds). |
| Firmware | [WLED](https://kno.wled.ge/) for the ESP8266. I didn't record the version. |

## The designs

These are the enclosure designs saved in Fusion. The version is the saved CAD version.

| Design | Version | Finished box |
| --- | --- | --- |
| Toyota | v12 | Yes, December 11, 2024 |
| Parker Record Label (Atlantic artwork) | v5 | Yes, December 21, 2024 |
| Flames | v6 | Yes, December 21, 2024 |
| Kia Grumpy Cat Rev 2 | v5 | Yes, February 4, 2025 |
| Holy Hand Grenade | No separate design found | Yes, February 9, 2025 |
| Cat | v5 | No photo found |
| Edmonton Oilers | v6 | No photo found |
| Yau Bing | v21 | No photo found |
| Template | v8 | Starting point for the others |

## Parts, materials and tools

### WLED controller

One set makes one controller. The full list is in [controller-bom.csv](files/controller-bom.csv).

| Part | Qty | Board label | Why it is there |
| --- | ---: | --- | --- |
| Controller PCB, 58.42 × 57 mm | 1 | | Holds the parts below |
| WeMos D1 Mini (ESP8266) | 1 | WEMOS_D1_Mini | Runs WLED |
| MP1584 buck converter module | 1 | MP1584 | Steps 12 V down to 5 V for the D1 Mini and the strip |
| SN74AHCT125DR, SOIC-14 | 1 | SN74 | Raises the 3.3 V data signal to 5 V |
| Resistor, 150 Ω, 0805 | 1 | R1 | In series with the LED data line |
| Capacitor, 1000 µF, radial | 1 | C1 | Smooths the 5 V supply to the strip |
| Capacitor, 0.1 µF, 0805 | 3 | C2, C3, C4 | Decoupling |
| Capacitor, 10 µF, 0805 | 1 | C5 | Buck converter input |
| 2-pin terminal block, 2.54 mm | 1 | DC1 | 12 V input |
| JST-XH 3-pin header | 1 or 2 | LED, SW2\|PIR | LED strip, and an optional second button or motion sensor |
| JST-XH 2-pin header | 0 or 1 | SW1 | Optional button |
| 2-pin headers | 4 | MP1584 | Mount the buck module |

### Box, wiring and lights

| Item | Used for | What the record shows |
| --- | --- | --- |
| DC socket, 12 V supply | Power | The enclosure is designed around a socket with a 10.8 mm body and 15.7 mm nut. I didn't record the power supply for each box. |
| 20 AWG wire | Power and LED strip | Listed in my BOM |
| 22 AWG wire | Buttons and motion sensor | Listed in my BOM |
| Momentary push buttons or a PIR sensor | Optional controls | Listed in my BOM as optional |
| M3 heat-set inserts, 4 | Mounting the controller | The template has four 4.35 mm holes for them |
| BTF-Lighting WS2812B strip, 30 LEDs/m on black and 60 LEDs/m on white | Colour boxes | Bought November and December 2024. I didn't record which one went in each box. I didn't record the LED count for each box either. |
| BTF-Lighting COB strip, 12 V, 6000 K, 8 W/m | Probably the plain white boxes | Bought December 21, 2024. The boxes it went into aren't recorded. I didn't record how the white LEDs are wired. |
| Rotary LED dimmers, 12 to 24 V, 6 A | Probably the plain white boxes | Bought January 8, 2025. Use isn't recorded. |

The tools were a 3D printer, a soldering iron and a bench power supply (Jesverty SPS-12003N).

## Enclosure sizes

These are design dimensions from the template, not measurements of a finished box. The complete list is in [enclosure-parameters-template-v8.csv](files/enclosure-parameters-template-v8.csv).

| Feature | Size |
| --- | --- |
| Overall depth | 40 mm (the Toyota box is 30 mm) |
| Walls and black back panel | 1.6 mm, which is eight 0.2 mm layers |
| Reflective layer inside the back | 0.8 mm |
| Faceplate | 0.8 mm |
| Border around the artwork | 10 mm |
| Lit band around the side | 18.9 mm (8.9 mm on the Toyota box) |
| Clearance between mating parts | 0.2 mm |
| DC socket hole | 11.0 mm |
| Push button hole | 12 mm |
| Controller mounting holes | 3.5 mm, 3.81 mm in from each edge |
| M3 insert holes | 4.35 mm across, 5 mm deep |
| Wall-hanging keyhole | 9 mm opening, 5 × 18 mm slot |
| Largest box | 255 × 225 mm, to fit the printer bed |

## Build a WLED box

I didn't write down each step while I was building. The sizes, connections and limits come from my saved design files. Steps marked *Reference* are general practice.

1. **Choose the artwork and depth.** Start from the template and set the overall depth. The side band takes up whatever depth is left after the back, socket and faceplate.
2. **Print the parts.** The box is a black back with a reflective layer inside, a frame with a translucent band, and a thin faceplate that carries the artwork.

   ![Two printed faceplates on a desk, a rectangular Atlantic label and an oval Toyota emblem.](media/faceplates.webp)

   *December 8, 2024. The Atlantic and Toyota faceplates before the boxes were lit.*

3. **Set the buck converter to 5 V.** *Reference:* the MP1584 module is adjustable. Power it on its own from 12 V and set the output to 5 V with a meter before the D1 Mini or the strip is connected.
4. **Solder the controller.** *Reference:* fit the small surface-mount parts first, then the modules, connectors and the large capacitor. Check the polarity of C1 and the direction of the SN74 chip.

   ![Lightbox controller lying on the bench with its silkscreen, D1 Mini, buck module and three white connectors visible.](media/controller-silkscreen.webp)

   *December 10, 2024. The assembled controller. The silkscreen shows the 11/2024 date and the connector names.*

5. **Wire it up** using the table below.
6. **Install WLED and set the LED count.** WLED starts with only 8 LEDs configured, so the rest of the strip stays dark until this is changed. The settings are in [controller-wiring.md](files/controller-wiring.md).
7. **Test it on the bench** before it goes in the box.
8. **Fit it in the enclosure.** Install the four M3 inserts, the DC socket and any buttons. Lay the strip inside, mount the controller and close the faceplate. I didn't record how the faceplate is held on.

### Connections

| Connector | Pin 1 | Pin 2 | Pin 3 |
| --- | --- | --- | --- |
| DC1, power | +12 V | Ground | |
| LED strip | 5 V | Data | Ground |
| SW2/PIR | 5 V | D2 (GPIO4) | Ground |
| SW1 | Ground | D3 (GPIO0) | |

**Don't hold the SW1 button while the power comes on.** The ESP8266 checks GPIO0 as it starts. If the button is holding it to ground, the chip waits for new firmware and WLED doesn't start ([Espressif's boot mode page](https://docs.espressif.com/projects/esptool/en/latest/esp8266/advanced-topics/boot-mode-selection.html)). Let go and switch the power off and on again.

LED data leaves the D1 Mini on **D4 (GPIO2)**. It goes through the SN74AHCT125 and then R1 to the strip. For a plain button on SW2/PIR, use only the ground and data pins.

### How many LEDs

The buck converter is rated for 3 A at most, and I designed for 2.5 A to be safe. My design notes say 62 LEDs, which only allows 40 mA for each one. That is too low for planning. Adafruit says an LED of this type can draw [up to 60 mA at full white](https://learn.adafruit.com/adafruit-neopixel-uberguide/powering-neopixels), and WLED assumes 55 mA. At 60 mA, 2.5 A is enough for about 41 LEDs.

For a longer strip, turn on WLED's [automatic brightness limiter](https://kno.wled.ge/features/settings/) and set the maximum current to 2,500 mA or less. It is normally on, but its usual setting is 3,000 mA, which is the most this converter can do. Then check the current with a meter with the strip at full white.

## Bench test

![LED strips illuminated on the workbench beside a controller, test leads and a power supply.](media/figure-06.webp)

*December 10, 2024. The controller running a strip on the bench. The supply reads 11.99 V, 1.165 A and 13.96 W.*

With the strip lit white, the bench supply showed **11.99 V, 1.165 A and 13.96 W** at the 12 V input. I didn't record how many LEDs were lit or the brightness setting, so this is one reading and not a limit.

![Assembled controller board with a module, terminals and wiring visible while powered on the bench.](media/figure-07.webp)

*December 10, 2024. Close-up of the same controller while powered.*

## Finished boxes

![Round Toyota lightbox with its face illuminated white.](media/figure-02.webp)

*December 11, 2024. The Toyota box showing white.*

![Atlantic record label lightbox glowing pink and purple on a dark wall.](media/atlantic-lit.webp)

*December 21, 2024. The Atlantic box on the wall.* [Watch the colours change (8 seconds, no sound)](media/atlantic-colour-change.mp4).

![Flames lightbox unlit, with its black edge and white side band visible.](media/flames-side.webp)

*December 21, 2024. The Flames box from the side. The white band around the edge is the part that glows.*

![Flames lightbox lit in red and yellow with a blue-purple glow around the side.](media/flames-lit.webp)

*December 22, 2024. The same box lit.* [Watch the edge change colour (4 seconds, no sound)](media/flames-colour-change.mp4).

![Illuminated grumpy cat face with warm outlines and whiskers.](media/figure-03.webp)

*February 4, 2025. The Grumpy Cat box lit on its own.*

![Close-up of the lit cat face showing the yellow eye, whiskers and evenly lit white muzzle.](media/cat-closeup.webp)

*February 6, 2025. Close-up of the cat's face.*

![Finished Holy Hand Grenade and Grumpy Cat lightboxes on a table.](media/figure-04.webp)

*February 9, 2025. Holy Hand Grenade and Grumpy Cat together.*

## How I checked the design

The PCB and schematic agree on all 13 parts, eight nets and 46 pad connections. The enclosure was drawn around 3D model v19, and that model has the same outline, mounting holes and part positions as PCB v39. That checks the drawings. I don't have a photo of a controller mounted inside a box.

![Top-down CAD image of the lightbox controller with D1 Mini module, supply components and connectors.](media/figure-05.webp)

*The saved controller design.*

## Files

| File | What it is | Version |
| --- | --- | --- |
| [controller-bom.csv](files/controller-bom.csv) | Controller, wiring and strip parts list | Matches PCB v39 |
| [controller-wiring.md](files/controller-wiring.md) | Connector pinouts and WLED settings | From schematic v21 |
| [enclosure-parameters-template-v8.csv](files/enclosure-parameters-template-v8.csv) | Enclosure sizes and the formulas behind them | Template v8 |
| [lightbox-toyota-v12.step](files/lightbox-toyota-v12.step) | Toyota enclosure and faceplate as solid parts, without the circuit board | v12, exported December 23, 2026 |
| [lightbox-parker-record-label-v5.step](files/lightbox-parker-record-label-v5.step) | Parker Record Label enclosure and faceplate as solid parts, without the circuit board | v5, exported December 23, 2026 |
| [lightbox-flames-v6.step](files/lightbox-flames-v6.step) | Flames enclosure and faceplate as solid parts, without the circuit board | v6, exported December 23, 2026 |
| [lightbox-kia-grumpy-cat-v5.step](files/lightbox-kia-grumpy-cat-v5.step) | Kia Grumpy Cat Rev 2 enclosure and faceplate as solid parts, without the circuit board | v5, exported December 23, 2026 |
| [lightbox-cat-v5.step](files/lightbox-cat-v5.step) | Cat enclosure and faceplate as solid parts, without the circuit board | v5, exported December 23, 2026 |
| [lightbox-edmonton-oilers-v6.step](files/lightbox-edmonton-oilers-v6.step) | Edmonton Oilers enclosure and faceplate as solid parts, without the circuit board | v6, exported December 23, 2026 |
| [lightbox-yau-bing-v21.step](files/lightbox-yau-bing-v21.step) | Yau Bing enclosure and faceplate as solid parts, without the circuit board | v21, exported December 23, 2026 |

Left out:

- **Fusion enclosure designs (template and seven boxes):** private. They have personal computer details saved inside. The STEP files have the shapes of the seven boxes. The template is only sketches, so its sizes are in the parameters file.
- **PCB and schematic:** third party. They include library parts whose sharing terms I haven't confirmed.
- **Separate artwork files:** third party. The faceplates in the STEP files show the same logos and characters, which belong to their owners.

## Not recorded

- Which boxes use WLED and which use plain white LEDs, and how the white ones are wired
- Filament, colours, infill and print orientation
- WLED version

The enclosure and controller are my own design. The artwork shown on the boxes belongs to its respective owners.
