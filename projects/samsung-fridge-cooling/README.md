# Samsung RF220NCTASR fridge not cooling until it's restarted

In June 2026 my Samsung French door fridge started warming up, freezer and fridge together, 12 to 18 hours after every restart. Unplugging it and plugging it back in brought the cooling back each time.

I blamed the inverter board, then the main board. Both were wrong. When I finally caught it failing, both boards were doing their jobs. The compressor was running, hot and vibrating, and the freezer still wasn't getting cold. That points to the sealed system: the compressor, the refrigerant and the pipes. I didn't have it tested with gauges, so I don't know which part failed. I replaced the fridge and didn't buy either board.

![Open control bay with a large main board on top, an inverter board below left and a small filter board below right.](media/three-boards.webp)

*June 28, 2026. The main board is at the top, the inverter board below it on the left and the power filter on the right. I covered the label numbers.*

## Applies to

- **Fridge:** Samsung RF220NCTASR/AA, 21.6 cu ft French door with a bottom freezer, made in March 2020. 115 V, R-134a refrigerant, 140 g.
- **Boards:** main DA92-00426G, inverter DA92-00768J, power filter DA27-00019M. The compressor is an MKV172C-L2J.
- **Symptom:** both compartments warm up together after hours of normal cooling, and a power cycle brings it back.
- **Other models:** the way of thinking works on any fridge with an inverter compressor. The button presses, pins and voltages are for this one. Check yours in its own service manual.

![Silver Samsung rating label listing model RF220NCTASR, R-134a 140 g, 115 V, 3.0 A and March 2020.](media/rating-label.webp)

*The rating label, photographed January 11, 2025. Match the model code on yours.*

## Safety

- **Unplug the fridge before you open the board cover or touch any wiring.** There is mains voltage on all three boards.
- **The inverter board stays dangerous after you unplug it.** It has two large 250 V, 560 µF capacitors. *Reference:* wait, then check they are discharged with a meter rated for it. Don't touch the board to find out.
- **The live readings on this page are low voltage, on the main board only.** I didn't probe the inverter board live. If you aren't used to working next to mains voltage, stop at the display tests and call a technician.
- **Don't cut, pierce or open the pipes.** *Reference:* the refrigerant is under pressure and has to be recovered with proper equipment. In the US that takes an [EPA-certified technician](https://www.epa.gov/section608/section-608-technician-certification-0). Check your local rules.
- **Watch the food.** My fridge side reached 9.5 °C during a failure.

## Parts, materials and tools

| Item | What it was for |
| --- | --- |
| AccuTemp display with two probes and alarms | The most useful tool here. It showed when the cooling stopped. I set the alarms at −26 and −18 °C for the freezer, and 0 and 6 °C for the fridge |
| Multimeter | Sensor and command voltages, one resistor |
| Thermal camera | Board temperatures, and confirming that it was cooling |
| Samsung service manual | Test modes, pin numbers and the sensor table |
| Phone | Time-stamped photos of the display |
| Repeat-cycle timer, rated 15 A | Kept it going until the new one came |

I looked up both boards and bought neither. The main board was CA$142.70 and the inverter about CA$211.

## Steps

This is the order that gets to the answer fastest, worked out from what I learned. What I actually did, including the wrong turns, is in the next section.

### 1. Rule out the simple things

1. Put a thermometer in each compartment and log the times. **Both warming together** means the cooling has stopped. Only one warming points to airflow, a damper or a fan.
2. Try another outlet. One socket on mine did fail under the compressor load, but the fridge failed on a different outlet too. I replaced the bad one later.
3. Clear any ice. I defrosted mine for three days with no change.
4. Check that the evaporator fan runs and the damper moves. Both of mine worked.
5. Make sure it isn't in showroom mode, where the lights work and the cooling is off.

### 2. Get readings while it is working

![Control panel with Ice Off, Freezer, Fridge and Energy Saver keys, and two blue lights lit.](media/display-panel.webp)

*June 29, 2026, 9:12 AM. The panel keys used for the test modes.*

1. **Self-diagnosis:** hold Ice Off and Energy Saver for 8 seconds. Mine showed no errors. It only catches a sensor that is open or shorted, not one that reads wrong.
2. **Load display:** hold Ice Off and Energy Saver for 6 seconds, then press Fridge. The lights show what the main board is asking for. Mine had F1 (compressor), F6 (condenser fan) and F7 (a door heater) on. F4 is the defrost heater.
3. Measure the sensors and the compressor command, below, so you have good numbers to compare with.

### 3. Catch it failing and don't restart it

This is the step that matters. A restart clears the evidence.

1. Note the time and both temperatures.
2. Feel the freezer's back panel. Warm means the defrost heater has been on. Cool with no frost means the coil behind it isn't cold.
3. Look at the light on the inverter board. Solid is normal. A repeating blink is a fault code.
4. Run the load display again and read F1, F4 and F6.
5. Listen to and feel the compressor. Is it running?
6. If F1 is off, measure the freezer sensor. If F1 is on, measure the compressor command.

### 4. Read the result

| What you find while it is warm | What it points to |
| --- | --- |
| F1 off, freezer sensor reads colder than it really is | The freezer sensor or its wiring |
| F1 off, sensor is right | The main board isn't asking for cooling |
| F1 on, no command voltage | The main board's output |
| F1 on, command present, compressor silent | Inverter board, wiring or compressor |
| F4 on, back panel warm | Stuck in defrost |
| **F1 on, command present, compressor running, coil not cold** | **The sealed system. This was mine** |

7. In the last case, feel the two pipes at the compressor. Take care, the outlet can burn. Mine was hot on the outlet side, and the pipe to the evaporator was only cool.
8. Stop there. Splitting a leak from a blockage or a weak compressor takes gauges and a technician.

## The readings

![White connector marked IVT COMP SIGNAL on the main board, with black, red and orange wires.](media/cn75-connector.webp)

*June 29, 2026. CN75, the upper connector, carries the compressor command. Pin 1 is at the arrow and pin 4 is at the bottom.*

| Reading | Pins | Working, June 29, 12:17 PM | Failing |
| --- | --- | --- | --- |
| Compressor command | CN75 pin 4 (orange) to pin 3 (red) | 2.0 V | **2.01 V, still there** |
| Inverter feedback | CN75 pin 1 (black) to pin 3 | Not recorded | 115 mV |
| Freezer sensor | CN30 pin 4 (red) to CN76 pin 1 (gray) | 3.58 V at −15.4 °C | Not needed, F1 was on |
| Fridge sensor | CN30 pin 6 (orange) to CN76 pin 1 | 2.46 V, about 7 to 8 °C | Not needed |
| Load display | | F1, F6 and F7 on | F1 and F6 on |
| Inverter light | | Solid | Solid |
| Freezer and fridge | | −15.4 °C and about 9.8 °C, cooling | −9.7 °C and 9.5 °C, warming |

The manual's table for these sensors is close to this. The voltage goes **up** as it gets colder.

| °C | −25 | −20 | −15 | −10 | −5 | 0 | 5 | 10 | 20 | 30 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Volts | 4.02 | 3.82 | 3.59 | 3.36 | 3.11 | 2.85 | 2.60 | 2.35 | 1.89 | 1.48 |

### How well it cooled on a good run

![Line chart of freezer and fridge temperatures falling over 14 hours to −23.6 and 3.5 °C.](media/cooling-run.webp)

| Time | Freezer | Fridge |
| --- | ---: | ---: |
| June 27, 10:10 PM | 21.1 °C | 23.6 °C |
| 10:55 PM | −2.1 °C | 20.1 °C |
| 11:31 PM | −8.7 °C | 15.5 °C |
| June 28, 12:01 AM | −11.5 °C | 12.6 °C |
| 12:30 AM | −13.5 °C | 10.2 °C |
| 12:59 AM | −15.1 °C | 8.2 °C |
| 6:00 AM | −20.5 °C | 4.5 °C |
| 12:29 PM | −23.6 °C | 3.5 °C |

This run is what fooled me. A fridge that gets to −23.6 °C looks like it has a healthy sealed system.

## What I tried, and where I went wrong

### June 26 to 28: the inverter board

I ruled out ice, the fan, the damper and the outlet. Then I opened the board cover.

![Inverter board with a tall silver heat sink, an orange light in the middle and two large brown capacitors.](media/inverter-board.webp)

*June 28, 2026. The inverter board. I covered the label numbers.*

- **By eye:** no burns, melted wires or bulging capacitors on either board.
- **R101:** about 0.6 Ω on the board. It should be 0.5 Ω, which is close enough with meter leads.
- **Thermal camera, just after shutdown:** main board about 37.9 °C, inverter heat sink about 39.4 °C, room 27 to 28 °C. Nothing was overheating. That doesn't rule out a fault that comes with heat.
- **Disconnect test:** with only the inverter plugged in, its light blinked once and went out. With the main board connected it did the same, and a relay clicked.

I read that single blink as the inverter failing its self-test, and the compressor wouldn't start at all that day. I put the inverter at 75 to 85%. **That was wrong.** One blink is probably just its normal standby.

### June 29, morning: the main board

I ran Samsung's forced operation. Hold Ice Off and Fridge for 8 seconds, then press any key within 15 seconds. It beeps and drives the compressor at 3,600 RPM until you cut the power.

The fan spun, the inverter light stayed solid, the compressor vibrated and the temperatures dropped. So the inverter worked. After a power cycle it restarted normally in about 7 minutes, which is its built-in delay.

I moved the main board up to 65 to 75%. My theory was that it finished a defrost and then forgot to restart the compressor. **That was wrong too**, for a few reasons:

- **I had the defrost timing wrong.** I first thought it defrosts after 12 hours of running, which matched the failures. The manual says about 6 hours for the first one and 12 to 23 hours after that.
- **I thought the heater was warming the freezer.** But it stayed below 0 °C for 12 to 24 hours after a failure. A stuck 200 W heater would have pushed it past 0 °C in an hour or two.
- **A cold test doesn't prove a hot part.** Forced operation showed that the inverter and compressor could run right after a rest. It said nothing about hour 14.

I also checked the defrost sensor through the board and got 16 to 18 kΩ with the freezer at −10 °C. The board's own parts affect that reading, so it only told me the sensor wasn't dead.

### June 29, later: the second look

Before I ordered anything I went back over the evidence. I had been picking the board by elimination and hadn't measured anything during a failure. The review also found a cheap suspect I'd skipped, the freezer sensor. I set a rule: **don't buy the main board unless F1 is off and the freezer sensor is right.**

### The failure I caught

It failed on June 29, 5 or 6 hours into a run, not 12. I had restarted it at 10:53 that morning. The back panel was cool with no frost. F1 and F6 were on, the command was 2.01 V, the condenser fan was spinning, and the compressor was running hot. The rule stopped me from buying the board.

### How the suspects moved

| Suspect | June 28 | After forced operation | After the second look | After good readings | After the failure |
| --- | ---: | ---: | ---: | ---: | ---: |
| Inverter board | 75–85% | 10–15% | 15% | 10% | Under 5% |
| Main board | 10–20% | **65–75%** | 40–50% | 55–60% | Under 5% |
| Freezer sensor | Not considered | Not considered | 20–25% | 15% | About 0% |
| Stuck defrost heater | Not considered | Not considered | 5–15% | 5% | About 0% |
| **Compressor or sealed system** | Under 10% | "Ruled out" | 10% | 8–10% | **About 85%** |

These are my guesses at the time, not measurements. The real fault was near the bottom until the last test.

## What I learned

- **Test it while it is failing.** One set of readings during a failure beat three days of testing a fridge that was working.
- **A good cold start doesn't clear the sealed system.** Mine reached −23.6 °C and still failed.
- **A power cycle that "fixes" it doesn't mean electronics.** It also gives a hot compressor a rest. I think the compressor's overload protector was tripping, which would explain the day it wouldn't start.
- **Write down what would change your mind before you buy a part.**

## Repair or replace

| Option | What I found |
| --- | --- |
| Main board | About US$120 refurbished, US$220 new, or CA$142.70 from Home Depot. It wouldn't have fixed it |
| Sealed-system repair | About $300 to $500 or more, before knowing the cause |
| Replace | CA$1,636.31 delivered, with the old one hauled away |

I ordered the new one on July 2, 2026 and it went in on July 9. By skipping the technician I gave up a possible claim on Samsung's 10-year compressor part warranty. *Reference:* that kind of warranty usually covers the part and not the labour. If your fridge is still inside it, ask before you decide.

**Measure the opening first.** My cabinet leaves 66 inches at the back. A GE GNE25DYRKFS I was looking at has a 68⅝ inch case and wouldn't have fit. The Samsung RF22A4111SR has a 65½ inch case. The height to the top of the hinge is 66¾ inches, but the hinge is at the front, clear of the cabinet. Compare case height, not only overall height.

### Keeping the old one going

The new one couldn't come before July 9, so I ran the old one on a repeat-cycle timer. The idea was to switch it off before it failed.

- I started at 485 minutes on and worked down to **200 minutes on, 15 minutes off**.
- The 15 minutes covers the 7 minute restart delay and gives the compressor a rest.
- It ran longer before failing at night, when the kitchen was cooler.
- With power cut this often it may never defrost. If the cooling fades over a few days, leave it off for 2 to 4 hours.

This was only to get through a week. *Reference:* use a timer rated for the fridge's motor load, keep the temperature alarm on, and move milk and meat if the fridge goes above 4 °C.

## How I checked it

The compressor running hot with the coil not getting cold is what I measured and felt. The sealed system is the conclusion from that. **It wasn't confirmed with gauges.** The new fridge went in on July 9, 2026.

## Where the records disagree

| Question | Sources | What to go by |
| --- | --- | --- |
| Where the boards are | My notes say the bottom panel in one place and the top in another | The photo. The main board is above the inverter in one bay |
| CN30 pin 5 | I read 4.0 V and first took it for a fan wire. The manual makes it the defrost sensor. The board is printed "I-R-FG" | The manual. 4.0 V would be about −24 °C |
| When I caught the failure | My notes say June 29. The display photos show −21.7 °C at 2:56 PM and −22.3 °C at 9:53 PM that day | June 29. It failed between the two photos and was cold again by the second |
| 10:53 or 10:55 PM reading | My notes say −1.5 and 20.5 °C at 10:53. The photo shows −2.1 and 20.1 °C at 10:55 | The photo is in the table |

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| Samsung service manual, with the two circuit diagrams I used | PDF and PNG | RF220NCTASR | Left out: third party. It's Samsung's. Start from [Samsung support](https://www.samsung.com/ca/support/) |
| Full rating label photo | JPEG | June 26, 2026 | Left out: private. It shows the serial number |

## Not recorded

- Whether it was a leak, a blockage or a weak compressor.
- Whether the evaporator fan was running during the failure. I didn't take the freezer apart to look.

Related: [Measuring and finding faults](../../bench/electronics-measurement-and-fault-finding.md) · [Electronics tools](../../tools/electronics-bench.md)
