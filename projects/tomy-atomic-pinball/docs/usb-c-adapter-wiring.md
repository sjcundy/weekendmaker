# Tomy Atomic Pinball USB-C adapter wiring

This is the module-level wiring reconstructed from the design notes, the original contact trace and the restoration closeout. The game passed a two-supply bench test and ran on the completed adapter. The closeout records the use of wired dummy cells in the original battery compartment.

The December 20 photos show a roughly 40 × 60 mm, 2.54 mm-pitch perfboard, using the carrier’s printed dimensions. The component side shows a red USB-C breakout at one end, two adjustable boards marked `D-SUN` at the other and a black module between them. The underside shows point-to-point joints and bridges. The installed view shows the perfboard alongside the dummy shells, with the cable passing through the opening in the battery door. Verify the individual module models, which adjustable board serves each rail and the pin-to-contact connections on the physical assembly before copying the layout.

Start with the [original wiring reference](original-wiring-and-repair.md) to identify the battery contacts on your game. It includes the direct patent and teardown links, the colour-marked wiring diagram, and the workbook used to check the connections. This conversion applies to the five-cell version.

The original tray has two long channels for the four-cell group and a separate slot for the single cell. Use the moulded cell orientation and trace the brass contacts rather than relying on the colours of temporary leads.

![Two translucent dummy shells and their leads in the original tray, with the 3 V marking visible.](../images/adapter-dummy-shells.webp)

*December 20. The board is out of the way in this view, which shows the marked shells and their position in the tray.*

## Modules and connections

```text
5 V USB-C sink breakout (VBUS and GND)
  ├── 3 V buck converter ─────────────────── D2+ and D2−
  └── isolated DC-DC ── 1.5 V buck ───────── D1+ and D1−
       input on USB side    input and output on floating side

Inside the game, the original contact joins D1− to D2+ when closed.
Sound board supply: D1+ (positive) and D2− (return).
```

| From | To | What to check |
|---|---|---|
| Breakout VBUS and GND | 3 V buck IN+ and IN−, and isolated DC-DC IN+ and IN− | Parallel input feeds. Use a 5 V sink breakout with proper USB-C sink termination and check the available input current. |
| Isolated DC-DC OUT+ and OUT− | 1.5 V buck IN+ and IN− | Keep both conductors on the floating side. Check the isolated output range under load against the buck’s input range. |
| 3 V buck OUT+ and OUT− | Dummy cell leads landing at D2+ (yellow) and D2− (pack return) | Meter readings across this pair should show about +3 V with the red probe at D2+. |
| 1.5 V buck OUT+ and OUT− | Dummy cell leads landing at D1+ (red) and D1− (white) | Meter readings across this pair should show about +1.5 V with the red probe at D1+. D1− stays separate from USB ground. |

The terminal names are from this game. Match the actual module markings to its datasheet and identify battery contacts with the batteries removed. The dummy shells carry the two outputs to the original contacts. The tray photos show two translucent shells in one long channel and a visible 3 V label. The wiring record gives four electrical nodes. The exact shell dimensions, individual contact connections and any internal links still need a physical trace. Never leave real cells connected to an externally powered battery circuit. Check that the carrier or enclosure keeps exposed conductors apart and the compartment cover does not pinch the cable. [Texas Instruments USB Type-C guide](https://www.ti.com/lit/eb/slyy228/slyy228.pdf)

## Reading the finished board

![The perfboard component side with the green converter boards at left and the red USB-C breakout at right.](../images/adapter-component-side.webp)

*December 20. The component side shows the two D-SUN boards, the black module and the USB-C breakout.*

![The perfboard solder side with point-to-point joints and the USB-C breakout at the right edge.](../images/adapter-solder-side.webp)

*December 20. The same carrier from the solder side, with the breakout kept at the right for comparison.*

The letters identify columns and the numbers identify rows. With the USB-C breakout at the right in both views, row 14 is at the top in the component view and row 01 is at the top in the solder view. Match a pad by its printed coordinates when comparing the faces.

| Face | Visible connection | Where to look |
|---|---|---|
| Component | Brown jumper from I13 to S13 | Long wire along the top, between the upper converter and the USB-C end. |
| Component | Orange jumpers from I09 to N07 and N06 to S06 | The diagonal and horizontal wires in the middle. |
| Component | Short brown jumper from Q04 to S05 | Beside the black module, near the lower end of the breakout header. |
| Solder | Horizontal link along row 04 from N04 to Q04 | Near the right of the upper half, above the vertical bridge. |
| Solder | Vertical bridge from N05 to N07 | Directly below the row 04 link. |
| Solder | Short link between S13 and T13 | Near the lower right mounting hole in the solder-side photo. |

These are visible pad-to-pad connections. The photos leave some pins under the modules and some lead ends out of view. Check continuity with the board unplugged to confirm hidden connections. Verify the voltage and polarity of each output before connecting the board to the game.

## Choosing the modules and laying out the carrier

| Item | Requirement to check before buying or soldering |
|---|---|
| 5 V USB-C sink breakout | Use a sink board with the CC connections for a 5 V source. Verify 5 V at VBUS with the intended charger and cable, and check its advertised current budget. |
| Main 3 V converter | Verify it will regulate down to 3 V from the USB input at motor startup and during play. Check peak current, voltage sag and heating. |
| Isolated DC-DC module | It supplies the input of the 1.5 V converter. Choose an isolated output whose loaded voltage and available current cover that converter. The planning notes considered a 5 V to 5 V module in the roughly 1 W class. Treat that as a design candidate pending a measured load and the selected datasheet. |
| Floating 1.5 V converter | Check the input headroom supplied by the isolation module and the ability to regulate at 1.5 V through the relevant load range. Keep its input and output wiring on the floating side. |
| Carrier, output leads and dummy shells | Mark USB ground, D2− and D1− clearly. A common copper strip, mounting screw or shield must not bridge the floating side to USB ground. Trace the four leads to the battery terminals with the pack unplugged, insulate exposed conductors and provide cable strain relief. |

The motor is why this matters. An earlier attempt with a 700 mA AC adapter failed, and my notes put it down to the motor’s starting current. If you have to choose substitutes, measure steady and startup loads on the two bench supplies first. Use those readings to check the two converter outputs and the combined USB input budget, accounting for conversion losses. A generic “1 A” module label gives no assurance about output sag or allowable heating on your carrier. The as-built module models, converter ratings and current readings on my game are still open in the record.

## Why the split supply matters

The original rail-bridging contact joins D1− to D2+. With it closed, D1− is 3 V above D2−. D1+ sits another 1.5 V higher, so a meter across the sound board supply sees about 4.5 V. If the 1.5 V converter shared the USB return, that same contact would connect the 3 V output to its own return. The isolated DC-DC module breaks that common return. The buck on its secondary side then regulates 1.5 V with respect to its own floating return.

| Red probe | Black probe | Expected with supplies on |
|---|---|---|
| D2+ | D2− | About +3 V across the main output. |
| D1+ | D1− | About +1.5 V across the floating output. |
| D1− | D2− | About +3 V with the rail-bridging contact closed. |
| PCB+ (D1+) | PCB− (D2−) | About +4.5 V with the rail-bridging contact closed. The across-board reading with the bridge open depends on what else connects the rails and is not a source setpoint. |

These figures are the expected readings for the traced connections. The September closeout confirms the functional test passed at the two supply setpoints. It gives no individual readings across the board or at startup.

## Checks before connecting an adapter

1. **Trace with power off.** Remove the cells and unplug external power. Identify each terminal, record its polarity and trace which contacts join the rails. Check a second time at the dummy leads, since a shell installed backwards can undo correct wiring at the converter.
2. **Set each output independently.** With the game disconnected, measure directly across each output pair. Set 3 V and 1.5 V at their own terminals. Confirm the converter input range, output range and current ratings against the load, including startup and transient draw. The September record confirms a passing functional test and gives no measured current or ripple figures.
3. **Check for accidental commoning.** Power down and disconnect the adapter from the game. Check continuity between the two output returns and between the isolated return and USB ground. An unexpected steady low-resistance path needs tracing before power-up. This check can catch a wiring short. Use the module datasheet to establish rated isolation. For powered measurements use a suitable floating meter, isolated input or differential probe and keep the oscilloscope protective earth connected. [Tektronix floating measurements](https://www.tek.com/en/documents/application-note/three-facets-floating-measurement-solutions)
4. **Bring up the game on current-limited supplies.** Start both limits at 0.1 to 0.2 A and raise them a little at a time. Verify the two rails first, then check the voltage across the sound board supply when the original contact closes. For this game the expected readings are +3 V at D2+/D2−, +1.5 V at D1+/D1−, and approximately +4.5 V at D1+/D2− while the contact is closed. If the contact only closes briefly, use suitable isolated measurement equipment to capture it. Stop on reversed polarity, unexpected current limiting, resets or excessive heating.
5. **Repeat on USB power.** Check the rail voltages under load, then exercise scoring, sound and lamps. Cycle power and inspect for loose leads, connector movement and cable strain before closing the compartment.

For a repeat build, record the installed module markings, exact terminal connections, measured voltages and current at startup and in steady play, and a picture of the carrier from each side. Test the game with the cable routed and the cover in position. To change back to batteries, turn off and unplug USB, remove all dummy pieces, then fit the real cells using the moulded positions. The September closeout establishes that the conversion was removable. It gives no individual load readings.

## If something fails at the bench

| Symptom | First check |
|---|---|
| The USB source shuts off or the main rail collapses when the contact closes | Power down. Confirm D1− has no installed wire or probe ground connecting it to the main return. With the adapter disconnected from the game, check the two returns for an accidental short. |
| The motor runs on batteries but won’t start on USB | Compare the 3 V rail at startup on the bench supply and USB adapter. Check whether the converter or USB source is reaching its current limit. Confirm the gearbox turns freely before increasing current within the verified ratings. |
| Motor and scoring work but there is no sound | Check D1 across its own terminals, then check the sound board voltage during contact closure. If both supplies are correct, trace the blue tone-contact pair and the speaker leads using the [original wiring reference](original-wiring-and-repair.md#harness-and-board-connections). |
| Sound works but the lamp is dark | With power off, check the lamp and the gear-contact path, including the two white lamp leads and the solder joints. |

The principle carries over to other battery conversions. Identify the original battery groups and when their returns connect, then measure each supply across its own terminals and each load across its actual supply nodes. That distinction matters whenever a circuit switches two supplies into series.
