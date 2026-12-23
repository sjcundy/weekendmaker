# Tomy Atomic Arcade Pinball original wiring and repair reference

This guide covers the early five-D-cell version that I restored. It records how the stock game works, how I matched the drawings to my wiring, and where to probe before repairing the board or replacing the batteries with USB power. Identify your version by the contacts and continuity. Jeff’s repair page also shows a later four-cell game with a different power arrangement.

## Drawings to have at the bench

| Reference | When to use it |
|---|---|
| [Tomy’s Pin-tables patent, GB2063077A](https://patents.google.com/patent/GB2063077A/en) | Read the description with the drawings for the bumper and scoring mechanisms. Figures 9 and 10 cover the sound contact and drive shaft. Figures 15 and 16 cover the sound board and power circuit. |
| [Jeff’s teardown and repair notes](https://www.jeff-z.com/pinball/toys/atomic/atomic.html) · [Electrical figures](https://www.jeff-z.com/pinball/toys/atomic/drawingbig-05.jpg) · [Instruction manual scan](https://www.jeff-z.com/pinball/toys/atomic/atomicpinballmanualbig-01.jpg) | Use the photos to orient the gears and locate the board. Open the electrical figures for a clean copy of the original drawing and the manual for operating controls. |

## Follow one hit through the game

1. The motor (184) turns the drive shaft. When the ball moves a detector around a bumper, the mechanism engages the bumper’s rack with the rotating gear. The bumper kicks the ball back onto the playfield.
2. The hit moves the scoring linkage and closes the sound contact (262). The scoring mechanism advances the reels, and the blue pair carries the sound-contact closure to the tone board (508).
3. The tone board uses its separate supply connections (510 and 512) to drive the speaker (506). The lamp (505) flashes through the motor-driven gear contact (384). This gives three separate things to check during a repair: scoring, hit-triggered sound and periodic lamp operation. [Patent operation and drawings](https://patents.google.com/patent/GB2063077A/en) · [Jeff’s teardown](https://www.jeff-z.com/pinball/toys/atomic/atomic.html)

## Harness and board connections

[Harness connection table as CSV](../files/harness-connections.csv) · [Connections workbook, with the sound board parts](../files/Atomic%20Pinball%20Electrical%20Connections.xlsx)

In the workbook, **D1** is the single-cell branch and **D2** is the four-cell branch. Figure 16 shows the four cells arranged as two series pairs in parallel, giving about 3 V with fresh cells. The extra cell contributes about 1.5 V. A continuity trace on this unit established that the rail-bridging contact joins D1− to D2+. With it closed, the two voltages add at the tone board.

| On this game | Wire | Trace or connection | Drawing reference |
|---|---|---|---|
| D1+ | Red | Single-cell positive to PCB+ | 510 |
| D1− | White | Single-cell negative to SW_2_AB, the bridged pair of switch tabs | The single-cell return |
| D2+ | Yellow | Four-cell positive to SW_3_B | The 3 V branch and switched connection to D1− |
| D2− | Black on the PCB branch | Four-cell return to PCB− | 512 |
| Tone contact | Two blue wires | Contact pair across PCB_1 and PCB_2 | 262 |
| Speaker | Yellow and white | Yellow to PCB_3, white to PCB_4 | 506 |
| Motor gear contact | Green and black | Green to PCB_5A, black to the motor’s black-wire tie point | 384 |
| Lamp | Two white wires | Workbook maps the lamp leads to PCB_5B and PCB_6 | 505 |
| Motor and tie point | Red and black | The teardown photo shows the red motor lead and the board’s black return attached to the same brass contact. The motor’s black lead ties to SW_3_A and the gear-contact return. Confirm both on your game before rewiring. | 184 |

**Check against the hardware.** On my trace, SW_3_A is a tie point. The rail bridge is between SW_2_AB and SW_3_B. The workbook labels the motor’s red lead at D2−, and the assembly notes place it at D2+. My colour annotations and the July 22 teardown photo support the workbook here. In the teardown photo the red motor wire and the black wire from PCB− visibly end on the same brass piece. That identifies the shared contact in the teardown view. Check continuity and polarity on your own harness before moving a lead. The workbook also swaps the individual tone-contact end labels between rows. The photo shows the blue pair going to the separate leaf contact, and the useful electrical check is the pair across PCB_1 and PCB_2.

![Solder side of the sound board on its speaker mount, with white, yellow, blue, red, black and green wires attached.](../images/sound-board-wires.webp)

*July 22, 2026, before I took any wires off. Down the right edge are the white and yellow speaker wires, the two blue tone-contact wires, red on the pad marked + and black.*

![Back of the power switch with black, white and yellow wires on its tabs, beside a U-shaped brass contact and the motor.](../images/power-switch-tabs.webp)

*July 23, 2026. The back of the power switch. The yellow wire runs from its tab to the brass battery contact. The black and white wires are on the other tabs.*

Keep the two white lamp wires identified separately. I resoldered them using the workbook mapping and confirmed the lamp worked. The closeout records that I did not independently verify the physical pad locations. If both leads are loose, trace them to the board pads and check for a bridge to the adjacent pad before applying power.

## Reading Figure 15 for a sound fault

My R, C and Q labels are a key to the workbook. Start at 510 and 512, then check the blue contact pair and yellow/white speaker pair before working through the transistor stages.

| Circuit area | Labels and reference values in the workbook |
|---|---|
| Supply filter | R1 and R2 are 1 Ω each. C1, C2 and C3 are recorded as 100 µF, 10 V. They sit at successive nodes from terminal 510 toward the audio circuit. Check electrolytic polarity against the board before replacement. |
| Oscillator around Q4 | R4 and R6 are 10 kΩ, R5 and R7 are 1 kΩ, C4 is 47 nF, and C6 and C7 are 2 nF. Q4 is marked C945. The trace is consistent with a Twin-T oscillator. |
| Tone contact and signal path | R3 is 220 kΩ. The traced path runs from Q4 through C5 to Q3, through Q1, then to Q2 and the speaker. Q1 and Q3 are marked C945 and Q2 is marked A1015. Check pinout before choosing substitutes. |

⚠️ C5 was unmarked. The workbook’s `100pF?` is an estimate. Its value was left unmeasured because the board worked. The exact behaviour of the oscillator with the tone contact open was also left unmeasured. Use the board trace and a safe measurement setup before extrapolating either detail to another unit.

## Mechanical references

- My mechanical notes describe the original battery cover crack and the inside cyanoacrylate and baking soda fillet. A reinforcing strip was discussed. The closeout confirms the repaired original cover went back on, and leaves the strip unverified.
- My July 22 Bambu Studio plate names two copies of the v2 leg STL and one spare cover STL. The mesh counts and dimensions in the 3MF match those STLs. The saved profile is X1 Carbon, 0.4 mm nozzle, 0.20 mm layers, four walls, 15% infill, supports on and PETG HF assigned to all three objects. This identifies the saved plate. The installed leg revision, material and print settings remain unverified. Compare the model against the sockets and trial-fit one leg before printing the pair.
- The spare cover’s original download record points to Cults3D. The listing names the same STL and gives its 80.42 × 130.5 × 8.4 mm dimensions. [Tomy Atomic Pinball Battery Cover by 6mmbrx](https://cults3d.com/en/3d-model/game/tomy-atomic-pinball-battery-cover)
- The v2 leg’s download record points to Thingiverse. I remember Printables instead. Its exact listing and designer remain unverified. The archive also has an earlier leg STL and a separate door STL, whose use is unverified. Neither is listed on the saved plate.
- The original rubber ran across two 6.5 mm posts, about 45 mm centre to centre. The caliper read 51.61 mm across the outside of both posts and 6.51 mm across one post, which gives 45.1 mm. The old band had split. It measured 13.5 mm wide, 1.5–1.6 mm thick and 112 mm long laid flat, about the same as the path around the posts. A new ring that long would have no tension, so don’t order by the old band’s length. The closeout supersedes the mechanical notes’ 1½-inch recommendation. I fitted 1-inch inside-diameter rings, one on each side of the playfield. The path around both posts is about 110.6 mm, so a 1½-inch ring (119.7 mm around) is about 9 mm too long and a 1-inch ring (79.8 mm around) stretches about 39%. Check tension, coverage and clearance to the ball path before ordering more.

![Digital caliper reading 51.61 mm across the outside of two clear posts, with the split black band around them.](../images/post-spacing.webp)

*July 22, 2026. The caliper reads 51.61 mm across the outside of both posts. The old band has split.*

See [USB-C adapter wiring and bench checks](usb-c-adapter-wiring.md) for the module connections, test readings and staged power-up.
