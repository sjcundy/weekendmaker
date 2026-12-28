# ARCBOT2030: Arduino Nano temperature, humidity and sit/stand timer

I made a couple of sci-fi-inspired temperature, humidity and sit/stand timer boxes for a Christmas gift exchange in 2024. I wanted practice making a custom PCB in Fusion. I made the sensor, display, buttons and LEDs removable so the parts could be reused. The resistors stay soldered to the board.

![Blue ARCBOT on a grey mat. The screen reads HUMIDITY 52%, with one white, one green and one blue LED lit.](media/humidity.webp)

*December 28, 2026. The first prototype, still working. It's missing the two printed buttons and their cover, so you can see the bare switches at the back.*

![Blue and red 3D printed gift boxes with gold ribbon. The red one is open with an ARCBOT inside, and its lid is propped in front to show the round gold twist lock.](media/gift-boxes.webp)

*November 18, 2024. The two gift boxes, with the red one open. The lid in front shows the twist lock on its underside.*

![Grey ARCBOT with its buttons, an LED and the sensor visible, packed in black tissue inside a red gift box.](media/unit-in-gift-box.webp)

*Close-up of the finished unit in the red box.*

## Applies to

| Part | Version |
| --- | --- |
| Sketch | 1.0.1, October 29, 2024 |
| Electronics (schematic and board) | v17 |
| Enclosure | r4 v1 |
| Controller | Arduino **Nano**. The sketch and the board label say Uno, but the board is laid out for a Nano. The one in my prototype has a USB-C port. |
| Power | 5 V through the Arduino's USB port |

Use these three versions as a set.

## Parts, materials and tools

This is for one unit.

| Part | Qty | Notes |
| --- | ---: | --- |
| Custom PCB, 58.5 × 61 mm, 1.6 mm thick | 1 | From the v17 board file |
| Arduino Nano | 1 | Plugs into headers on the board |
| DHT22 temperature and humidity sensor | 1 | |
| SSD1306 OLED display, 128 × 64, I²C | 1 | Address `0x3C` |
| SW-520D tilt switch | 1 | Resets the timer |
| Tactile button, 6 mm | 2 | Power and mode |
| LED | 8 | 2 white, 2 red, 2 green, 2 blue. The clips are designed for a 5.4 mm hole, which suits 5 mm LEDs. |
| Resistor, 220 Ω, through-hole | 8 | R1 to R8, one per LED |
| Resistor, 10 kΩ, through-hole | 1 | R9, DHT22 pull-up |
| JST-XH header, 2-pin | 11 | LEDs, buttons and tilt switch |
| JST-XH header, 3-pin | 1 | DHT22 |
| JST-XH header, 4-pin | 1 | Display |
| Female headers for the Nano | 1 set | |
| M3 heat-set inserts | 8 | Four in the top of the body and four in the bottom |
| M3 countersunk screws | 8 | Four through the top plate and four through the base. I didn't record the length, so check it against the plate and your inserts. |
| PETG filament | | The saved print file has every part set to grey PETG |

I used Fusion for the board and enclosure, Bambu Studio and an X1 Carbon for the printing, and the Arduino IDE for the sketch. You also need a soldering iron and a way to crimp JST-XH plugs.

## Connections

| Device | Arduino pin | Other side |
| --- | --- | --- |
| DHT22 data | D2 | 10 kΩ to 5 V |
| Tilt switch | D3 | Ground |
| Power button | D4 | Ground |
| Mode button | D5 | Ground |
| White LEDs 1 and 2 | D6, D7 | 220 Ω each, then LED to ground |
| Red LEDs 1 and 2 | D8, D9 | 220 Ω each, then LED to ground |
| Green LEDs 1 and 2 | D10, D11 | 220 Ω each, then LED to ground |
| Blue LEDs 1 and 2 | D12, D13 | 220 Ω each, then LED to ground |
| Display SDA, SCL | A4, A5 | 5 V and ground to the display |

The buttons and tilt switch use the Arduino's internal pull-ups, so they don't need their own resistors.

![Front and back of the blue ARCBOT 2030 circuit board before assembly.](media/bare-board.webp)

*October 22, 2024. Both sides of the bare board. The connectors are labelled by part and polarity. I blurred the board maker's order number.*

## Build it

I didn't keep notes for each step. The order below follows my files. Steps marked *Reference* are general practice.

1. **Have the PCB made.** Open the schematic and board in Fusion or EAGLE and export the fabrication files.
2. **Print the enclosure and LED clips.** Use the settings below.

   ![First Bambu plate preview with three enclosure pieces.](media/enclosure-plate-1.webp)

   *Plate 1: the body, top plate and base plate.*

   ![Second Bambu plate preview with the remaining enclosure pieces and a group of LED clips.](media/enclosure-plate-2.webp)

   *Plate 2: the display cover, button cover, two buttons and eight LED clips.*

3. **Test the fit before soldering.** Check that the buttons move freely and that the display opening and USB port line up. [Test-fitting printed parts](../../bench/test-fitting-printed-parts.md)

   ![Back of the blue prototype, showing a USB-C port in its slot, two bare push switches and the eight LEDs.](media/back.webp)

   *The back of the prototype. The USB port has to line up with the slot. The two switches sit under the printed buttons on a finished unit.*

4. **Solder the nine resistors, the JST-XH headers and the Nano headers.** R9 is the 10 kΩ one.
5. **Check it before connecting power.** *Reference:* compare the Nano's pin labels with the board, check for a short between 5 V and ground, and check the polarity of each LED lead. [Board bring-up](../../bench/electronics-board-bring-up.md)
6. **Install the libraries.** In the Arduino IDE, add [DHT sensor library](https://github.com/adafruit/DHT-sensor-library), [Adafruit GFX](https://github.com/adafruit/Adafruit-GFX-Library) and [Adafruit SSD1306](https://github.com/adafruit/Adafruit_SSD1306).
7. **Upload the sketch** with the board type set to Arduino Nano.
8. **Connect the display, sensor, buttons, tilt switch and LEDs.** At power-up the display shows BOOTING and the LEDs light one at a time, then flash three times. If the display isn't found, the sketch stops there and nothing lights.
9. **Try each mode and the tilt reset,** then close the enclosure.

   ![Base of the prototype with ARCBOT2030, an NFC symbol and XMAS 2024 in white. Three corners have screws and one hole is empty.](media/base.webp)

   *The base, with a screw at each corner. This one is missing a screw and that hole is damaged.*

### Print settings

These are the settings saved in the print file.

| Setting | Value |
| --- | --- |
| Printer and nozzle | Bambu Lab X1 Carbon, 0.4 mm |
| Layer height | 0.20 mm |
| Walls | 2 |
| Top and bottom layers | 5 and 3 |
| Infill | 15% grid |
| Supports | **On for the top plate only,** tree (auto). Off for everything else. |
| Material | Bambu PETG Basic on every part. ABS and TPU are also loaded in the file, but no part uses them. |
| Temperatures | Nozzle 250 °C (255 °C first layer), textured plate 80 °C |

### Enclosure sizes

These are design dimensions.

| Feature | Size |
| --- | --- |
| Body | 77.3 × 68.8 × 50 mm |
| Top plate | 77.3 × 65.6 × 22.9 mm, including the raised display mount |
| Base plate | 77.3 × 65.6 × 7.4 mm |
| Walls | 1.6 mm |
| Clearance | 0.2 mm |
| M3 insert holes | 4.6 mm across, 5.7 mm deep |
| LED clips | 8 mm body, 9.5 mm cap |
| USB opening | 12.3 × 4.7 mm |
| Recess in the base | 25 mm across, sized for an NFC tag |

## How it works

- **Power button:** turns the display and LEDs on and off. When you turn it off, it says GOODBYE, the LEDs go out one at a time, then they flash three times.
- **Mode button:** steps through temperature, humidity, stand time, and a cycle mode that shows each one for 10 seconds.
- **Tilt it** to restart the timer.

It starts in cycle mode with a 30-minute timer. The timer counts down in minutes and stays at 0 until you tilt the box.

If you turn it back on with the power button in cycle mode, BOOTING stays on the display for about 10 seconds. The LEDs finish first and go dark, so it can look stuck. Give it a few seconds and the first reading comes up.

![Three views of the prototype: TEMPERATURE 22C / 72F with two green LEDs, STAND TIME 29 min with every LED lit, and GOODBYE with a sleepy face as the LEDs go out.](media/screens.webp)

*Temperature, stand time and shutting down.*

### What the lights mean

The white LEDs show the mode: the first for temperature, the second for humidity and both for the timer. The coloured LEDs work as a rough gauge. I took these ranges from the sketch.

| Coloured LEDs lit | Temperature | Humidity |
| --- | --- | --- |
| One red | 27 °C and up | 35% and below |
| Both red | 25 to 26 °C | 36 to 40% |
| Red and green | 24 °C | 41 to 45% |
| Both green | 22 to 23 °C | 46 to 50% |
| Green and blue | 19 to 21 °C | 51 to 55% |
| Both blue | 17 to 18 °C | 56 to 60% |
| One blue | 16 °C and below | 61% and up |

In timer mode all six start lit and go out one at a time as the time runs down. The last one left is red.

### Settings you can change

These are in the “User Defined Variables” section of the sketch.

| Setting | Saved value |
| --- | --- |
| `maxSitMinutes` | 30 |
| `modeSelected` | `MODE_CYCLE` |
| `ledBlinkDelay` | 250 ms |
| `ledFlashNum` | 3 |
| `isPowerOn` | `true` |

## What changed along the way

Early versions of the sketch used different parts. Versions 3 and 4 used a 16 × 2 LCD instead of the OLED. I also laid out the wiring for a 50 × 70 mm prototype board before I designed the PCB, but I don't have anything showing that I built it.

The October 29, 2024 sketch note says I revised the documentation and circuit design to match what I had built. It doesn't say what changed.

## How it's holding up

I plugged in the first prototype on December 28, 2026 and went through every mode. The display, sensor, both buttons, the tilt switch and all eight LEDs still work.

| What I did | What it showed |
| --- | --- |
| Temperature | 22 °C / 72 °F, both green LEDs |
| Humidity | 52%, green and blue. Later 50%, both green |
| Stand time | 29 minutes, all six coloured LEDs |
| Tilted the box | The timer went back to 30 minutes |

## Limits

- The temperature and humidity readings come straight from the DHT22 and haven't been calibrated.
- The sketch stores the temperature as a whole number that can't go below zero. It is meant for indoor use.
- The buttons and tilt switch don't respond during the start-up and shutdown animations.
- I made a couple of these in 2024 and I'm not actively developing it.

## Files

| File | What it is | Version |
| --- | --- | --- |
| [arcbot2030.ino](files/arcbot2030/arcbot2030.ino) | Arduino sketch | 1.0.1, current |
| [arcbot2030-electronics-v17.sch](files/arcbot2030-electronics-v17.sch) | Schematic for Fusion or EAGLE | v17, current |
| [arcbot2030-electronics-v17.brd](files/arcbot2030-electronics-v17.brd) | Board layout for Fusion or EAGLE | v17, current |
| [arcbot2030-enclosure-r4-v1.f3d](files/arcbot2030-enclosure-r4-v1.f3d) | Editable Fusion enclosure | r4 v1, current |
| [arcbot2030-enclosure-r4-v1.3mf](files/arcbot2030-enclosure-r4-v1.3mf) | Bambu Studio print file with all parts. It was originally named r3 v22, but the models inside are r4 v1. | r4 v1, current |
| [v1.ino](files/earlier-sketches/v1/v1.ino) | Earlier sketch | Superseded |
| [v2.ino](files/earlier-sketches/v2/v2.ino) | Earlier sketch | Superseded |
| [v3.ino](files/earlier-sketches/v3/v3.ino) | Earlier sketch for a 16 × 2 LCD | Superseded |
| [v4.ino](files/earlier-sketches/v4/v4.ino) | Earlier sketch for a 16 × 2 LCD | Superseded |
| [LICENSE-MIT.txt](files/LICENSE-MIT.txt) | Licence for the sketches | |
| [LICENSE-CC-BY-NC-SA-4.0.txt](files/LICENSE-CC-BY-NC-SA-4.0.txt) | Licence for the schematic, board, enclosure and print file | |

Left out:

- **Original Fusion electronics archive (v17):** private. It contains personal computer details. The schematic and board above are from the same version.

The schematic and board include symbols and footprints from Autodesk's component libraries. Those keep their own terms.
