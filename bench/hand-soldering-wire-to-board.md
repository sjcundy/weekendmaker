# Hand soldering a wire to a circuit board

Use this for an accessible wire joint on an unpowered, low-voltage hobby board with an intact pad or through-hole. For a lifted pad, damaged trace or an unknown connection, identify the electrical path and assess the damage before applying heat.

## Set up and identify the joint

1. Remove batteries and unplug the board. Confirm the circuit is unpowered before handling it. Photograph the connector, wire position and both sides of the board. Identify the pad from the schematic or a [continuity trace](tracing-low-voltage-wiring.md), especially when several wires have the same colour.
2. Secure the board under good light. Use a temperature-controlled iron, a suitable tip, electronics solder and compatible flux. Set up local fume extraction near the joint and keep your head clear of the plume. With leaded solder I start at 330 °C for wire to about 22 AWG and 360 °C for 18 to 14 AWG or a pad on a ground plane ([all presets](electronics-bench-reference.md#44-memory-presets-leaded-sn63pb37-unless-noted)). Keep the iron in its stand between steps. [HSE guidance on solder fumes](https://www.hse.gov.uk/asthma/solderers.htm)
3. Inspect the pad and the wire. Clip back damaged strands if you have enough slack and expose only the length that needs to reach the joint. Arrange the wire so the finished joint will have support. Keep nearby insulation and connectors clear of the iron.

## Make and check the joint

1. Clean and lightly tin the tip. Hold the wire in place and heat the pad and wire together. Feed a small amount of solder onto the heated joint. Once it has flowed onto both surfaces, remove the solder and iron and hold the wire still as the joint cools. If the solder beads up or the pad starts moving, stop and let the area cool before troubleshooting. [Adafruit’s joint examples](https://learn.adafruit.com/adafruit-guide-excellent-soldering/making-a-good-solder-joint)
2. Inspect with light and magnification. Check for coverage at the wire and pad, stray strands and bridges to neighbouring pads. Remove excess solder with suitable braid if needed and inspect again. [Common soldering faults](https://learn.adafruit.com/adafruit-guide-excellent-soldering/common-problems)
3. With power disconnected, measure from the wire to a separate point on the same net. Compare nearby pads against the circuit’s expected connections. Restore cable support and confirm the cover has clearance. Apply power only after the paths and polarity match the circuit, then test the function the wire serves.
