# Tracing low-voltage wiring before you take it apart

Use this for battery-powered or externally supplied hobby electronics. Start with the original circuit intact when possible. If the equipment has mains wiring or stored energy you cannot safely isolate, use the service procedure for that equipment.

## Record and trace

1. Photograph the harness before disconnection. Include both ends of each connector, keying or polarity marks, and the board face. Label wires or plugs by position as well as colour, and use the same names in your notes and photos.
2. Remove batteries, unplug external supplies and confirm the circuit is unpowered. Set the meter to continuity with the leads in the common and voltage/resistance jacks. Touch the probes together to check the meter and leads. [Fluke continuity testing guide](https://www.fluke.com/en/learn/blog/digital-multimeters/how-to-test-for-continuity)
3. Start from a known terminal. Test each candidate destination and record the wire colour, connector and pin at both ends. Record the position of any switch or contact. Repeat in each position that affects the path.
4. If several points beep, read the resistance and compare with your shorted probes. Motors, lamps and parallel paths can also give a low reading. Where practical, unplug one end of the harness and repeat to distinguish a direct wire from a path through the circuit.

## A worked example

These rows are from the table I made for [Tomy Atomic Pinball](https://github.com/sjcundy/weekendmaker/blob/main/projects/tomy-atomic-pinball/README.md). The [full table](https://github.com/sjcundy/weekendmaker/blob/main/projects/tomy-atomic-pinball/files/harness-connections.csv) is with the article.

| Connection | Wire | Where it goes |
| --- | --- | --- |
| D1+ | Red | Single-cell positive to PCB+ |
| D1− | White | Single-cell negative to SW_2_AB, the bridged pair of switch tabs |
| D2+ | Yellow | Four-cell positive to SW_3_B |
| Speaker | Yellow and white | Yellow to PCB_3, white to PCB_4 |
| Lamp | Two white wires | PCB_5B and PCB_6 |

Colour alone isn't enough here. The game has two yellow wires and four white ones in these five rows, and both lamp wires are white. Label each one by position before you unplug it.

## Check before reconnecting

Compare the trace with the diagram and recheck any disagreement on the unit. Mark inferred connections separately from ones you measured. Before applying power, check polarity, neighbouring pins and any returns the circuit requires to remain separate. Keep a copy of the final table with the project.
