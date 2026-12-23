# 1991 MR2 sound system: amplifier bypass, wiring table and speakers

The factory amplifier in my 1991 MR2 had failed, and the wiring behind the radio was a mess of old crimps. In October and November 2025 I mapped every wire, built a new labelled harness, bypassed the amplifier and fitted new speakers in the doors and behind the seats. It now runs a Sony XAV-AX3200 head unit with Android Auto. In December 2026 it is all done and working great.

![Sony touchscreen stereo playing music in the centre of the MR2 dash, above the green-lit heater controls.](media/stereo-in-dash.webp)

*January 14, 2026. The Sony in the dash, with the trim back on. I blurred the map on the screen.*

## Applies to

- **Car:** 1991 Toyota MR2 Turbo (SW20), Canadian, with Premium Audio and the separate factory amplifier.
- **Amplifier:** Toyota 86280-17060, Matsushita CY-BS397A, 12 V, 4 Ω. Check yours for the same number.
- **Plugs:** R1 is the 14-pin radio plug. S10 (10-pin) and S11 (14-pin) are the amplifier plugs. Toyota draws other versions of the radio differently, so check your own diagram before you cut anything.

## Safety

- **Disconnect the battery before you cut or join wires.** One radio wire is always live.
- **Never ground a speaker wire, and never join two speaker negatives.** *Reference:* most modern head units drive both sides of each speaker, and a ground can destroy the output.
- Keep a fuse in both power feeds.

## Parts, materials and tools

| Item | Exact product and size | Status |
| --- | --- | --- |
| Head unit | [Sony XAV-AX3200](https://helpguide.sony.net/ev/xav-ax32/v1/en/contents/TP1000428673.html), 6.95 inch, with Android Auto | Fitted |
| Door speakers | NVX NSP65, 6.5 inch coaxial | Fitted |
| Rear speakers | NVX NSP35, 3.5 inch coaxial | Fitted |
| Door tweeters | Factory | Kept |
| Power antenna switch | Used Toyota push button switch from a pick-and-pull yard, part number not recorded | Fitted in a blank next to the fog light switch |
| Speaker plugs | Metra 72-8104 for Toyota | Bought with the speakers |
| Wire | Fermerry silicone wire, 16, 18 and 20 AWG, six colours | Bought for the harness |
| Plugs | Molex style 4.2 mm, 10, 8 and 6 pins, from a Preciva Mini-Fit Jr crimp kit | Used |
| Splices | Wago 221 lever connectors | On the harness in the bench photo |
| Splices | Wirefy solder-seal connectors | Bought in October 2025 |
| Harness tape | Tesa 51608 fleece tape | Bought for the harness |
| Terminal removal kit | JRready ST5355 | Bought in October 2025 |
| Multimeter | | Used to check for breaks |

## What was there

![A white Toyota radio plug with a pink crimp connector on almost every wire.](media/old-crimps.webp)

*October 13, 2025. The factory radio plug, with a crimp on almost every wire.*

The old radio was a Sony CDX-GT220 with one pair of audio outputs on the back. The wires had been cut and joined more than once, in colours that didn't match Toyota's. I couldn't trust any of it, so I started again from the wiring diagram.

## How the factory system works

The radio doesn't drive the speakers. It sends a small signal to the amplifier through S11, and the amplifier drives the speakers through S10.

**The radio also gets its power through the amplifier plugs.** Battery, accessory and ground come in at the amplifier and go back out to the radio. If you only unplug the amplifier, the radio goes dead. That is why the bypass needs three links as well as the speaker wires.

![Diagram of three links between the amplifier plugs, with a table of speaker pins and colours.](media/amplifier-bypass.webp)

## Steps

### 1. Map the wires

1. Pull the radio and find the R1 plug. The amplifier plugs are S10 and S11.
2. Write down each wire's pin and colour, and check it against the Toyota diagram. My finished table is in [Files](#files).
3. With the battery disconnected, check continuity from each S10 speaker pin toward its speaker.

My check found problems on both front channels and the rear right:

| Pair | Continuity | What I did |
| --- | --- | --- |
| Front right | Yes, but marked for a follow-up | Two wires: S10-1 to IJ1-2 for positive, and S10-5 to IJ1-3 for negative |
| Front left | No, on both wires | Not recorded |
| Rear right | Positive yes, negative no | Not recorded |
| Rear left | Yes, on both wires | Nothing needed |

My sheet doesn't say where the other end of each test was.

### 2. Build the harness

![New harness on a bed: three white plugs, labelled wires, orange lever connectors and a red and white audio lead.](media/new-harness.webp)

*October 15, 2025. The three plugs before they went in the car. The orange lever connectors are Wagos.*

I split the wires into three plugs so each group comes apart on its own.

| Plug | What it carries | Wire |
| --- | --- | --- |
| 10 pin | Battery, accessory, ground, dash lights, antenna, amplifier turn-on, mute and beep | 16 AWG for battery, accessory and ground. 20 AWG for the rest |
| 8 pin | Eight speaker wires, positive and negative for four corners | 18 AWG |
| 6 pin | Four small signals and their ground, for the amplifier | 20 AWG |

1. Print a label for both ends of every wire: its job, the Toyota colour and the factory pin.
2. Crimp the terminals and tug each one before it goes in the plug.
3. Check each wire from end to end with the meter.
4. Wrap the harness in fleece tape so it doesn't rattle.

The 6-pin plug and its audio lead are only for the amplifier. With the amplifier bypassed they aren't needed.

### 3. Bypass the amplifier

1. Unplug S10 and S11 from the amplifier.
2. Join these pins on the car side of the plugs:

| Link | From | To | Fuse |
| --- | --- | --- | --- |
| Battery | S10-8 | S11-3 | 15 A DOME |
| Accessory | S11-7 | S11-9 | 15 A RAD & CIG |
| Ground | S10-7 | S11-10 | |

S10-8 is red. One of my sheets says blue-green, but the other sheet and Toyota say red.

3. Connect the head unit's speaker outputs to the 8-pin plug, and the 8-pin plug to the S10 speaker wires. Match the pins in the diagram above.
4. Insulate every pin you didn't use.
5. *Reference:* before you connect the head unit, turn the key on and check for 12 V at R1-3 and R1-9. R1-3 should stay live with the key off, and R1-9 shouldn't.

The amplifier turn-on wire also feeds the antenna relay and, on cars that have it, the rear woofer amplifier. I didn't record whether my car has the factory rear woofer and its own amplifier. The new stereo didn't raise my power antenna, so I gave the antenna its own switch in [step 6](#6-add-a-power-antenna-switch).

### 4. Fit the rear speakers

![Large and small new NVX speakers beside two old speakers, one square and one on a metal bracket with three arms.](media/old-and-new-speakers.webp)

*November 5, 2025. The new NVX speakers are at the top. The two old ones are below.*

![A black NVX speaker on a blue printed mount, screwed to the yellow body behind the seat.](media/rear-speaker.webp)

*November 8, 2025. One of the rear speakers on its printed mount, with the trim off.*

1. Remove the trim behind the seats and take out the old speaker.
2. Screw the NSP35 to the printed mount with two screws.
3. Bolt the mount to the body through its three tabs, and plug in the speaker.
4. Check that the trim clears before you press it home.

The fitted mounts were done by November 8, two days before I saved v4, so they may be a slightly earlier version. I didn't record their material or print settings. These are the design dimensions from Fusion v4:

| Part of the mount | Design dimension |
| --- | --- |
| Ring | 54 mm inside, 74 mm outside, 3.5 mm thick |
| Speaker screw holes | 2.8 mm |
| Tab holes | One 9.9 mm and two 6.4 mm |
| Harness holder | 18.8 × 41.5 mm base, 3.5 mm thick |
| Allowed for the NVX speaker | 77.7 mm opening, 117 mm across, screws 93.4 mm apart |

### 5. Fit the door speakers

![Black ring with three mounting tabs, four small screw holes and a square clip.](media/door-bracket.webp)

*November 8, 2025. The door speaker mount, off the car.*

I modified this black ring so its bolt holes line up with both the new 6.5 inch speaker and the door. That way I didn't have to change the door itself. I kept the factory tweeters.

1. Take off the door trim and the old speaker. *Reference:* peel the plastic sheet back carefully so you can seal it again.
2. Hold the new speaker against the ring and mark where its screws land. The old speaker needed a 5¼ inch space, 2⅛ inches deep.
3. Make the new speaker holes in the ring, and leave the three door tabs as they are. I didn't record the sizes or positions of the new holes.
4. Bolt the ring to the door with the factory holes and fit the speaker. Then wind the window all the way down before the trim goes on.

The tweeters share the door speaker's wires, so nothing extra is needed for them.

### 6. Add a power antenna switch

The new stereo didn't trigger the power antenna, so I added a switch for it. My videos from March 20, 2026 show the new stereo out, the old Sony back in the dash and the antenna up. I think I was checking that the old radio still raised it.

1. I tried it first with a temporary switch, in March 2026.
2. That was only a test, so I replaced it with a proper Toyota push button switch. It sits in one of the blank spots next to the fog light switch, so it looks like it belongs there. I masked it and painted the button black.
3. The switch sends power to the antenna's trigger wire. The power comes from an add-a-fuse tap at the fuse box, on a fuse that is live in accessory mode. The tap plugs in where the fuse was and gives you a second fused wire.

![Fuse tap, white plug, red and black wires, two clear lever connectors and a black test switch on a table.](media/antenna-switch-wiring.webp)

*March 23, 2026. The wiring with the temporary test switch, before it went in. Red runs from the fuse tap to the switch. Black runs back from the switch to the white plug.*

![Power antenna fully raised on the rear corner of the yellow MR2.](media/antenna-up.webp)

*March 23, 2026. The antenna up, later the same day.*

![A switch wrapped in blue tape with only its black button showing, in front of two cans of Rust-Oleum spray paint.](media/antenna-switch-paint.webp)

*March 23, 2026. Painting the button. The cans are Rust-Oleum Painter's Touch in matte black, and Painter's Touch 2X in matte clear.*

The switch stays in when you press it, and the antenna goes up. The antenna goes down when you press the switch again or turn the car off. You can't leave it up by accident, because the accessory power goes off with the key.

I didn't write down which fuse I used or its rating, so I can't give you a full wiring diagram. *Reference:* find the antenna trigger wire in the Toyota diagram for your car, and put a fuse in both slots of the tap. For R1-7, the antenna wire, my sheet says black-red and Toyota's CD player diagram says green-black. Check the pin on your car.

## The amplifier

![Rusty metal amplifier case with a Toyota label reading model 86280-17060.](media/amplifier-label.webp)

*October 21, 2025. I covered the serial number.*

![Open amplifier with two black Toshiba TA8210H chips against a metal heat sink.](media/amplifier-open.webp)

*October 21, 2025. The two large chips are Toshiba TA8210H.*

The old chips are fried. I have two of these amplifiers and neither works, so it is bypassed for now. I might repair it one day.

## What I learned

- **The radio's power runs through the amplifier.** A dead radio after unplugging the amplifier doesn't mean the radio is bad.
- **Label by pin, not by colour.** I swapped the colour codes on all eight speaker labels. The pin numbers and the plus and minus signs are right, so the pins are what to trust.
- **Check the power antenna before the trim goes back on.** A new stereo might not trigger it. Mine didn't.
- **Test the car's own wires first.** Three of the four corners needed another look before any new speaker went in.

## How I checked it

I checked the pins, fuses and the three links on this page against the Toyota diagram. The system was finished and working great when I confirmed it in December 2026. I didn't record any voltage, current or sound level readings.

## Where the records disagree

| Question | Sources | What to go by |
| --- | --- | --- |
| Speaker colours | The labels say S10-1 is blue and S10-5 is light green. The colour column and Toyota have them the other way round. The other three pairs are the same | Toyota and the table on this page |
| S11-7 | My wire list calls it the antenna. My bypass list calls it accessory | Accessory. Toyota shows it fed by the RAD & CIG fuse |

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [mr2-audio-wiring.csv](files/mr2-audio-wiring.csv) | CSV | December 22, 2026 | All 24 radio and amplifier wires: pin, colour, job, my plug, gauge and notes. Made from my 2025 workbook and checked against Toyota |
| [mr2-speaker-mounts-v4.f3d](files/mr2-speaker-mounts-v4.f3d) | Fusion F3D | v4, November 10, 2025 | The rear mount, the harness holder and a flat door ring |
| Toyota wiring diagram, pages 156 to 158 | PDF | 1991 | Left out: third party. It's Toyota's. [Toyota's technical site](https://techinfo.toyota.com/) sells access |

The Fusion file also has this flat ring sized for the 6.5 inch speaker: 142 mm opening, 165 mm across, screws 156 mm apart. I don't think I used it. Treat it as a starting point and test the fit first.

![Fusion view of a flat ring with three tabs and four small holes.](media/door-ring-design.webp)

## Not recorded

- The exact date the Sony went in, and how it is mounted in the dash. Photos show the old radio still there on November 3, 2025 and the Sony working on January 14, 2026.
- The part number for the antenna switch, which fuse feeds it and its rating, and the date the Toyota switch went in.
- How the front left and rear right wires were fixed.

Related: [Tracing low-voltage wiring](../../bench/tracing-low-voltage-wiring.md) · [Test-fitting printed parts](../../bench/test-fitting-printed-parts.md) · [MR2 dash LEDs](https://github.com/sjcundy/weekendmaker/blob/main/projects/mr2-dash-leds/README.md)
