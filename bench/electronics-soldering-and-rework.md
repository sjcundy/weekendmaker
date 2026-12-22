# Electronics soldering, reflow and rework

These are the methods I use for low-voltage hobby boards. Decide what you need to heat, what is nearby and how you will inspect the work before choosing a tool. [Electronics bench tools](../tools/electronics-bench.md#soldering-stations)

## Prepare the bench

- Disconnect batteries and power supplies, check the board is unpowered, and photograph the orientation of connectors and parts to be repaired. Set up the holder, lighting and magnification with room for the iron or hot-air nozzle to reach the work.
- Use a static-dissipative workstation for sensitive parts. Keep them in their protective packaging until needed and use suitable ESD tools. A heat-resistant mat needs its own ESD rating to serve both purposes. [ESD Association workstation guidance](https://www.esda.org/esd-overview/esd-fundamentals/part-3-basic-esd-control-procedures-and-materials/)
- Set up local fume extraction and keep your head clear of the plume. Wear eye protection for clipping and desoldering. Keep cleaning solvents away from hot or powered work. [HSE solder-fume guidance](https://www.hse.gov.uk/asthma/solderers.htm)

## Choose the heat tool

| Job | Where I start |
| --- | --- |
| Header, through-hole wire or large copper area | C245 iron. Use a tip that contacts the pad and lead together. For a large pad, try a wider tip or controlled preheat before extending the time on the joint. |
| Small exposed leads and fine-pitch touch-up | C210 or C115 with the microscope. Match the tip to the pad and check the adjacent pins after each pass. |
| Part with joints underneath, or a multi-pin part to remove | Hot air with a nozzle matched to the part. Assess surrounding plastic, light components and the board’s thermal mass before using preheat. |
| Whole small board | Hot plate if the board fits the heated area and the assembly is suitable for plate reflow. Check the temperature at the work with a thermocouple and use the paste and part limits to choose the profile. |

## Hand soldering and tip care

Clean the tip with brass wool as needed and re-tin it so solder wets the working face. Park the iron in its cradle during pauses and leave fresh solder on the tip at shutdown. For a wire repair, follow the [wire-joint procedure](hand-soldering-wire-to-board.md) and check the connection before powering the board.

## Surface-mount assembly and repair

1. Clean and inspect the pads. For paste-and-place assembly, apply enough paste for each pad and check for overlap before placing components. Verify orientation and placement under the microscope while the board is still cool.
2. For removal, choose airflow and a nozzle that heat the joint area without moving neighbouring parts. Inspect under magnification and lift the part only once the solder releases it. Let the area cool and assess the pads if a part will not lift freely.
3. Remove excess solder from the pads with braid and a suitable iron tip, then inspect for lifted pads or torn traces. Apply fresh paste or compatible flux as appropriate, place the replacement and confirm orientation before heating again. Use the solder-paste and component documentation for the temperature limits and confirm them at the work.
4. Let the solder set without moving the board. Look for misalignment, bridges and joints that failed to wet. Clean flux residue when required by the product instructions, once the work has cooled, and let the board dry before [first power-up](electronics-board-bring-up.md).

[Adafruit hand-soldering and surface-mount examples](https://learn.adafruit.com/adafruit-guide-excellent-soldering/surface-mount) · [Joint inspection examples](https://learn.adafruit.com/adafruit-guide-excellent-soldering/common-problems)
