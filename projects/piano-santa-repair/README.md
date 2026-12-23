# Piano-playing Santa toy repair: nothing works with fresh batteries

My father picked up a piano-playing Santa at Value Village. It didn't work, and he asked me to fix it so he could have it at work for kids to play with. I repaired it on December 7, 2026. The battery terminals were corroded and a red wire was broken. The music, lights and movement all work now, and I didn't need to buy any parts.

The part that fooled me was the last one. The toy does nothing until you press its button, so on the bench a good board looked dead.

![Open brown plastic base with a speaker, a narrow green circuit board, and loose red and black wires.](media/open-base.webp)

*December 7, 2026, 1:31 PM. The base opened up. The loose red wire at the left is the one that was broken. The loose black wire was fine. I took it off so I could get the board out to inspect it.*

## Applies to

- **Toy:** a Santa at a piano with music, lights and a motor. It runs on four AA batteries (6 V). I have no brand or model.
- **Board:** narrow, single sided, with the main chip under a black blob on a small second board. Six three-legged transistors, marked Q1 to Q3 and Q5 to Q7.
- **Pads:** battery, M+ and M2 for the motor, SPK+ and SPK− for the speaker, and GND, S1 and S2 for the button or mode switch.
- **Symptom:** nothing at all with fresh batteries. The same checks suit most battery toys.

## Parts, materials and tools

| Item | What it was for |
| --- | --- |
| White vinegar | Dissolving the corrosion on the battery terminals |
| Grinding pen | Cleaning the metal back to bright |
| Isopropyl alcohol (IPA) | Rinsing off the vinegar |
| DeoxIT | Protecting the cleaned contacts |
| Soldering iron and solder | The broken red wire |
| Multimeter with diode mode | Transistors, wires and board traces |
| Bench power supply set to 6 V | Powering the board without the batteries |

## Steps

This order starts with the quickest checks and is worked out from what I found. On the day I tested the board before I knew about the button.

### 1. Look for the button first

1. Read the case and look for a button, a "try me" switch, a tilt switch or a light sensor. Mine has a push button.
2. Fit good batteries and press it. Try every switch position.

### 2. Clean the battery contacts

1. Take the batteries out. *Reference:* the white or green crust from alkaline cells is irritating. Wear gloves and eye protection.
2. Wipe the terminals with vinegar to break down the crust.
3. Go over them with the grinding pen until you see clean metal. Don't grind through the plating more than you have to.
4. Rinse with vinegar again, then with IPA. Let it dry.
5. Put a small amount of DeoxIT on the contacts.

### 3. Check the wires

1. Open the case and take a photo before you move anything.
2. Pull gently on every wire where it meets the board, the battery box, the switch and the speaker. Look for bare or loose ends.
3. Set the meter to continuity and check from each battery terminal to its pad on the board.
4. Resolder any broken wire. Take the batteries out first.

On mine, the contacts and the wire were the only faults. If yours works now, stop here.

### 4. Power the board on the bench

1. Unplug or disconnect the motor and speaker. I left the lights on.
2. Set the supply to 6 V, with a low current limit. *Reference:* 100 to 200 mA is enough for this check.
3. Check the polarity twice and connect it to the battery leads.
4. **Read 0.00 A as "asleep", not "dead".** Mine showed no visible current. A sleeping toy chip uses microamps, and a bench supply can't show that.
5. Press the button, or briefly join its two pads. Now watch the current and the lights.

### 5. Test the transistors, only if it is still dead

![Edge of a brown circuit board with black three-legged transistors, one marked 8550, beside a red light.](media/transistors.webp)

*2:16 PM. The transistor next to LED4 reads 8550.*

1. Disconnect the power and set the meter to diode mode.
2. With the flat face to the left, number the legs 1, 2 and 3.
3. Take all six readings: 1 to 2, 2 to 1, 1 to 3, 3 to 1, 2 to 3 and 3 to 2.
4. A reading near zero both ways can be a short. No reading in either direction on any pair can be an open part. Parts on the board also change the readings, so compare matching transistors with each other.

The [transistor test page](../../bench/electronics-transistor-diode-tests.md) explains the readings in more detail.

## What the transistor tests showed

None of the six had a shorted or open junction. I worked out the types from how they behaved on the board, so treat them as ⚠️ likely and not confirmed.

| Position | Likely type | Likely legs 1, 2, 3 | What I saw |
| --- | --- | --- | --- |
| Q1, Q2 | NPN | Base, collector, emitter | Both match. They read both ways between 2 and 3, so there is probably a diode on the board |
| Q3 | N-channel MOSFET | Source, drain, gate | The first readings jumped around. They settled after I shorted the legs together |
| Q5, Q6 | NPN with a resistor from base to emitter | Emitter, collector, base | Both match |
| Q7 | PNP | Leg 3 is the base | Leg 1 has a steady path of about 2 V. The reading from 1 to 2 climbs, like a capacitor charging |

Q3 is a good one to know about. A MOSFET gate holds a charge from the last reading. Short all three legs together before each set.

## What I learned

- **No current doesn't mean a dead board.** This is the main one. The chip sleeps until the button is pressed.
- **Start with the cheap faults.** Battery contacts first, then the wires, then the button, and only then the transistors and the chip.

## How I checked it

The board traces had no breaks. After I put it back together I pressed the button, and the music, lights and movement all worked. That was on December 7, 2026. I haven't recorded how it has done since.

## Where the records disagree

| Question | Sources | What to go by |
| --- | --- | --- |
| Transistor markings | My notes say none could be read. The 2:16 PM photo shows 8550 on one, and a 2:29 PM photo shows 8050 on another | The photos. *Reference:* 8550 is a common PNP part and 8050 is its NPN partner. I haven't matched either to a Q number |
| Photos | My notes say there are none. My phone has four from that day | The photos. Two are on this page |

## Files

No design or project files exist for this article.

## Not recorded

- Where on the red wire the break was.
- The toy's brand and model.
- The meter readings themselves. I only wrote down what they pointed to.

Related: [Tracing low-voltage wiring](../../bench/tracing-low-voltage-wiring.md) · [Soldering a wire to a board](../../bench/hand-soldering-wire-to-board.md) · [Electronics tools](../../tools/electronics-bench.md)
