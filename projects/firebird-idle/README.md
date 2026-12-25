# 1997 Firebird LT1 hard start and low idle: fuel pressure regulator

In August 2026 a family 1997 Firebird was starting hard, nearly stalling at stops, misfiring and smelling of raw gasoline. I spent a day on it with two scan tools, a multimeter and a vacuum tester. I found two real faults, and neither one was shown to be the cause.

A mechanic fixed it on September 2, 2026 by replacing the **fuel pressure regulator**. By September 5 the low idle, hard start, smoke and misfire were all gone. The mechanic also replaced the heater hoses on the same visit.

The regulator was on my list of suspects, with a free check beside it that takes about a minute. I have no record of doing that check, so this page is mostly about the order I should have worked in.

![Scan tool screen listing five powertrain codes: P0300, P0400, P0403, P0441 and P1543.](media/trouble-codes.webp)

*August 7, 2026. The five codes on the car. None of them names the fuel pressure regulator.*

## Applies to

- **The car:** 1997 Pontiac Firebird Trans Am, 5.7 L LT1 V8, six-speed manual. The odometer reading isn't recorded.
- **How to tell yours matches:** the LT1 has its fuel pressure regulator on the fuel rail, with a small vacuum hose attached.
- **Other cars:** the vacuum hose check only applies to a regulator that has a vacuum hose.

## Symptoms

- The idle dropped very low at stops, and the engine nearly stalled.
- It was hard to start and needed the throttle pumped.
- It lost power now and then, with puffs of white or light smoke.
- On August 6, 2026 it ran rough and smelled strongly of raw gasoline, both at idle and while driving.
- That night the check engine light flashed after about 10 minutes, stopped for about 30 seconds, then flashed again.

A flashing check engine light means a misfire bad enough to damage the catalytic converter. With a raw fuel smell as well, the car shouldn't be driven.

## What had been done before

This is from memory, with no invoices for the work.

| When | Work | Result |
| --- | --- | --- |
| About May or June 2026 | Optispark distributor, ignition coil, plugs and wires | Better |
| Shortly after | One faulty injector replaced | Ran much better |
| About a month later | All eight injectors replaced as a precaution | Ran well at first |
| Three to four weeks after that | | Hard starting began, and it got worse from there |

The car was running well before the last job, so the parts disturbed by it were worth checking first. The regulator is on the fuel rail, which has to be moved to change the injectors. That makes a connection likely, but it isn't proven.

## Finding the fault

1. **Read the codes on August 7.** There were five, in the table below. I cleared them before saving the freeze frame, so I lost the engine data from the moment of the misfire. P0300 came back right away.
2. **Tested the exhaust gas recirculation (EGR) valve with vacuum.** It wouldn't hold any, so its diaphragm was torn. The valve had failed.
3. **Plugged the EGR vacuum hose and drove the car.** Nothing changed. The engine also started to knock on that drive, with the light flashing.
4. **Checked the oil and parked the car.** The level was normal and it didn't smell of fuel. The car stayed off the road until it was repaired.
5. **Measured the under-hood fuse box with the engine running.** One half had been fed through an added relay at some earlier time. It read 13.2 V, against 13.7 V on the factory side. That half feeds the injectors, ignition and several engine sensors.
6. **Listed what was left to check,** including the regulator, and booked the mechanic.

| Code | Meaning | What came of it |
| --- | --- | --- |
| P0300 | Misfire on more than one cylinder | Active. It gives no cause |
| P0400 and P0403 | EGR flow and control circuit | The valve really had failed |
| P0441 | Fuel vapour purge flow | Not followed up in my records |
| P1543 | Low A/C refrigerant | Not related |

A second scan tool showed 29 codes. That was a stored history with no dates, and I didn't treat them as current faults.

![Relay socket with yellow, black, red, white and blue wires joined under red tape, beside the fuse box.](media/added-relay.webp)

*August 7, 2026. The added relay that feeds half of the fuse box. The taped joints need a proper repair, and that is a separate job that is still open.*

I used a BlueDriver and an Autel AP200, both on the [automotive tools page](../../tools/automotive.md#scan-tools-and-electrical).

## Wrong turns

- **The test drive.** A torn diaphragm can't open the valve, so plugging the hose couldn't change anything. The vacuum test had already answered the question. The drive put a misfiring engine at risk for nothing.
- **Following the codes.** They pointed at the EGR valve, which was bad, but the raw fuel smell and hard start pointed at fuel.
- **Theories before measurements.** Fuel pressure, manifold vacuum, fuel trims, compression and the spark plugs were all on the list and none of them has a recorded result.

## A better order

This is **a reference order** for these symptoms and not a record of what I did. Work with the engine cold, outdoors or with good airflow, and with no flames or sparks nearby.

1. **Save the codes and the freeze frame** before clearing anything.
2. **Look for a fuel leak** along the rail, the injectors and the line fittings. If fuel is dripping, stop there and don't start the engine.
3. **Check the oil** for a high level, a fuel smell or a milky colour.
4. **Pull the small vacuum hose off the fuel pressure regulator and look for liquid fuel.** The regulator has a rubber diaphragm with fuel on one side and engine vacuum on the other. If the diaphragm leaks, the engine draws raw fuel in through that hose. Wet fuel means the regulator has failed. A faint smell alone doesn't prove it. *Reference:* owners describe this check for the LT1 on [CamaroZ28.com](https://www.camaroz28.com/forums/lt1-based-engine-tech-9/running-rich-hard-start-363333/).
5. **If the hose is dry, measure the fuel pressure** and watch whether it holds after the pump stops. *Reference:* one [Corvette owner](https://www.corvetteforum.com/forums/c4-tech-performance/2471233-hard-starting-problem-possibly-solved-fpr.html) found almost nothing in the hose, and the leak only showed with the system under pressure.
6. **Then move on** to the plugs, fuel trims, manifold vacuum and compression.

I haven't given a fuel pressure figure because the two I have don't agree. One source says 38 to 41 psi and the other says 41 to 47 psi with the vacuum hose off. **Neither is confirmed,** so check a workshop manual for your engine.

## What the mechanic did

The mechanic did this work on September 2, 2026. I don't have an invoice, so the details are short.

- **Fuel pressure regulator:** replaced. This is the repair that cleared the symptoms.
- **Heater hoses:** replaced. One had been leaking in May 2026, where an earlier repair had used generic hose that wasn't routed properly. I cut out the damaged part, joined in a new piece with a coupler and tightened it with a worm clamp. That kept the car going until the mechanic fitted the new hose on this visit.

## Parts

| Part | Number | Status |
| --- | --- | --- |
| Fuel pressure regulator | ACDelco 217-3295 (GM 19236424) | Fitted by the mechanic |
| Heater hose | GM hose, number not recorded | Ordered May 12, 2026. Fitted by the mechanic |
| EGR valve | GM Genuine 214-5083 (GM 17113381), $92.06 | Delivered August 13, 2026. Not fitted by the mechanic, and I have no record of it going in since |

My notes list a different EGR valve, 17113382, for the automatic transmission. Match the valve to the transmission before ordering.

## How it was checked, and how it is holding up

On September 5, 2026 the low idle, hard start, smoke and misfire were all gone, and the car was cleared to drive. I have no scan from after the repair, so I can't say whether the EGR and purge codes have come back. The new EGR valve wasn't fitted on that visit, so expect the EGR codes to return until it is. A leak check on the heater hoses isn't recorded either.

## Files

No design or project files exist for this article.

## Not recorded

- How the mechanic found the failed regulator, and the cost.
- Which heater hoses were changed, and the type and amount of coolant.
- What caused the knock, and whether it has been heard since.
- The odometer reading.
