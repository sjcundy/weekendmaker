# 3D printed cube lamp with an ESP32, WLED and swappable covers

I built a small USB-powered cube lamp with my boys in June 2022. They wanted to try making their own lamps, and I wanted one base that could take different covers. The first cover was inspired by a Star Wars Holocron. Sixteen addressable LEDs stand in four printed channels around the middle of the lamp, and an ESP32 in the base runs them with WLED.

![The assembled cube lamp glowing through its patterned cover, on a glass shelf.](media/finished-lamp.webp)

*June 14, 2022. The lit lamp with its first cover.*

## Applies to

- **LED strip:** a 5 mm wide, 5 V WS2812B strip with 120 LEDs in 2 m (60 per metre). Four LEDs fit in each channel. A 10 mm wide strip won't fit.
- **Controller:** an ESP32 development board with its pin rows about 22.5 mm apart, up to 28.3 mm wide, with a micro-USB port.
- **Printer:** the diffuser is the tallest part at 101.6 mm, and the largest footprint is 109.6 × 109.6 mm.

## Parts and materials

| Item | What I used |
| --- | --- |
| LED strip | ALITOVE WS2812B, 5 V, 5 mm wide, 6.6 ft with 120 LEDs, bought May 15, 2022. The lamp uses 16 |
| Controller | DORHEA ESP32 board (ESP-32S / NodeMCU-32S style, CP2102 USB chip), from a pack of three bought May 8, 2022 |
| Clear parts | Eryone transparent PLA: channels, channel covers, round brackets and lamp diffuser |
| Black parts | Overture PLA: both bases and the Holocron cover |
| Wire | 22 AWG silicone wire and heat shrink |
| Screws | Two M3 for the ESP32 board and four M3 to join the bases. I didn't record the lengths |
| Printer | Elegoo Neptune 2S with a 0.4 mm nozzle |

The strip and board above are the ones I bought in the weeks before the build. I didn't photograph the markings on the ones inside the lamp.

## Design dimensions

These come from the later diffuser design, saved June 17, 2022, and from the print files. I haven't measured the printed parts.

| Feature | Design size |
| --- | --- |
| Strip channel, inside | 68 mm long for four LEDs at 17 mm each, 5.6 mm across for the 5 mm strip |
| Channel, outside | 77.6 × 15.2 × 9.6 mm |
| Channel cover | 77.6 × 15.2 × 3.6 mm |
| Round brackets | 47 × 47 × 12.8 mm. Upper cover 47 × 47 × 4.8 mm |
| Lamp base and ESP32 base | 109.6 × 109.6 mm, 8 mm and 21.6 mm tall |
| Lamp diffuser | 99.6 × 99.6 × 101.6 mm in the June 16 file |
| Holocron cover | 106.4 mm cube |
| Micro-USB opening | 8 × 3.5 mm plus 0.2 mm clearance |

An earlier version of the design has a 67 mm channel. The 68 mm one matches the print files, because 68 mm plus the walls comes to 77.6 mm.

## Print the parts

The saved Cura projects all use a modified CHEP FF profile.

| Saved Cura setting | Value |
| --- | --- |
| Layer height | 0.28 mm, including the first layer |
| Line width | 0.45 mm |
| Wall thickness | 0.9 mm |
| Top and bottom | 3 layers each |
| Infill | 25% cubic |
| Temperatures | 205 °C nozzle, 60 °C bed, from the transparent Eryone PLA profile saved with the clear parts |
| Speed | 60 mm/s print, 50 mm/s outer wall, 25 mm/s first layer |
| Retraction | 6 mm |

Print four channels, four channel covers, two round brackets and one of everything else. That is 15 parts with the optional bracket cover. The Holocron cover needed some cleanup on my printer.

Use the separate lamp diffuser file. It is 99.6 mm across, saved two days after the photo above. The one on the combined plate is 100 mm, from before I added 0.2 mm of clearance per side.

## Put it together

![Early light unit with two rows of four LEDs lit between square clear ends, wired to clip leads beside a pair of pliers.](media/early-light-test.webp)

*May 22, 2022. An early version of the light, tested on clip leads. The ends are square here. The final brackets are round.*

1. Cut four pieces of strip with four LEDs each, on the cut marks.
2. Join them in a chain, output to input, with about 2 in of silicone wire between pieces. Leave 4 to 4½ in at the input end.
3. Insulate the joints with heat shrink. Test the strip as you go, before it goes into the channels.
4. Slip each piece into a clear channel and slide its cover on.
5. Stand the four channels around the lower round bracket, feed the wire through the centre and fit the upper bracket. Its cover is optional.
6. Run the wire through the lamp base. Mount the ESP32 board to its own base with two M3 screws.
7. Connect the strip's power, ground and data to VIN, GND and D13. Those are the labels on my board, so check yours, and check that VIN is the 5 V from USB.

   ![Close view of an ESP32 board in a breadboard, with VIN, GND and D13 at the bottom of the left pin row.](media/esp32-board-labels.webp)

   *May 13, 2022. The board labels. VIN, GND and D13 are together at the USB end.*

8. Join the two bases with four M3 screws. Set the diffuser on, then the cover.
9. Install [WLED](https://install.wled.me/) and set it for 16 WS281x LEDs on GPIO 13. Set the current limit to suit your USB supply and start at low brightness. I didn't record the current the lamp draws or the rating of the USB supply. I used an ordinary cheap one.

My notes say I also connected it to Alexa.

## What I learned

- The cover slips over the diffuser and isn't screwed down, so I can design a new one without touching the electronics.
- The first diffuser file had no clearance. I took 0.2 mm off each side in the later one.
- For another build I'd test all 16 LEDs at low brightness before fitting the diffuser. A bad joint is hard to reach after that.

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Cube Lamp - LED Channels and Diffusers.3mf](files/Cube%20Lamp%20-%20LED%20Channels%20and%20Diffusers.3mf) | Cura project | June 14, 2022 | LED channels and their covers |
| [Cube Lamp - LED Diffuser Channel Mounting Bracket.3mf](files/Cube%20Lamp%20-%20LED%20Diffuser%20Channel%20Mounting%20Bracket.3mf) | Cura project | June 14, 2022 | Round brackets that hold the channels |
| [Cube Lamp - Lamp Diffuser.3mf](files/Cube%20Lamp%20-%20Lamp%20Diffuser.3mf) | Cura project | June 16, 2022 | Clear lamp diffuser with the added clearance |
| [Cube Lamp - Lamp Shade Base.3mf](files/Cube%20Lamp%20-%20Lamp%20Shade%20Base.3mf) | Cura project | June 14, 2022 | Lamp base |
| [Cube Lamp - ESP32 Base.3mf](files/Cube%20Lamp%20-%20ESP32%20Base.3mf) | Cura project | June 14, 2022 | Bottom base for the ESP32 board |
| [Cube Lamp - Holocron Lamp Shade.3mf](files/Cube%20Lamp%20-%20Holocron%20Lamp%20Shade.3mf) | Cura project | June 14, 2022 | Holocron cover |
| [Cube Lamp - Holocron Cover ESP32 WS2812B LED.3mf](files/Cube%20Lamp%20-%20Holocron%20Cover%20ESP32%20WS2812B%20LED.3mf) | 3MF model | June 2022 | All 15 parts together, with no slicer settings. Has the older 100 mm diffuser |
| [cube-lamp-parts-v4.step](files/cube-lamp-parts-v4.step) | STEP | v4, exported December 23, 2026 | The whole lamp as solid parts, to edit in any CAD program |
| [cube-lamp-covers-v6.step](files/cube-lamp-covers-v6.step) | STEP | v6, exported December 23, 2026 | The Holocron cover, and a Star Wars cover that may not be finished |
| [led-channel-early-v3.step](files/led-channel-early-v3.step) | STEP | v3, exported December 23, 2026 | An early LED channel and diffuser. Superseded |
| Fusion designs: covers v6, and diffuser v3 and v4 | Fusion | June and July 2022 | Left out: private. They have a folder path from my computer saved inside. The STEP files above have the same shapes |

The same print files are on [Printables](https://www.printables.com/model/226037-cube-lamp-holocron-cover).

## Not recorded

- The WLED version and settings.
- Screw lengths, and the nozzle temperature for the black parts.
- Any measurement of the printed parts.
