# 2003 Ford Focus high idle and stalling: idle air control valve

My son's 2003 Ford Focus would idle high, then drop too low and sometimes stall. I opened the case on May 29, 2026. After I replaced the idle air control valve in August the high idle and stall didn't come back, but there was a new problem, where the revs hung for about a second. By September 19, 2026, with the Motorcraft valve and its own molded seal in, the idle and stalling problem was gone and the car ran well. The hanging revs stopped too.

I blame wrong data in the parts database. It listed the aftermarket valve as a match, and it isn't one for this car. The aftermarket valve came with a flat gasket, the original seal is a pair of joined O-rings, and the two valves have different faces where they meet the engine.

![Two idle air control valve flanges side by side. The Motorcraft CX1775 on the left has a flat face with two small pockets. The BWD 31065 on the right has large pockets above and below the ports.](media/valve-flanges.webp)

*September 19, 2026. Motorcraft CX1775 on the left, BWD 31065 on the right.*

## Applies to

- **The car:** 2003 Ford Focus SE wagon with the 2.0 L DOHC Zetec four-cylinder and a manual transmission. It had 196,829 km on August 23, 2026.
- **How to tell yours matches:** the idle air control (IAC) valve bolts on with two bolts and has two round ports side by side. Check whether your engine has a groove around each port for a molded seal, as in the photo further down.
- **Other engines:** Ford sold this Focus with more than one 2.0 L engine. Look up the valve by engine as well as by year.

## Symptoms

- High idle on a cold start or after hard acceleration, with the revs rising without the throttle.
- Then the idle dropped below normal, and sometimes the engine stalled. The last time I noted it, the car idled high at a stop sign, dropped and stalled.
- Time, a quick rev or switching the key off and on sometimes cleared it.
- It was getting worse. Cleaning the throttle body helped only for a while.
- No engine fault codes were stored at any point.

## Parts

| Part | Number | Status |
| --- | --- | --- |
| Idle air control valve | Motorcraft CX1775, $81.62 | Used. Ordered September 13, 2026, and in the car by September 19 |
| Molded seal, two joined O-rings | Motorcraft CG756, $11.48 | Used. It's the only seal this valve needs |
| Idle air control valve | BWD 31065, listed as a replacement for CX1775 | Fitted August 26, 2026, then replaced |
| Flat composite gasket | Came with the BWD valve | Used, then damaged in the trials |
| Throttle position sensor | NGK TH0106 | Bought but not fitted, because the old one tested good |

I read the live data with a BlueDriver, which is on the [automotive tools page](../../tools/automotive.md#scan-tools-and-electrical).

## Finding the fault

1. **Read the codes.** There were only body codes (B1499, B1503 and B1325). On August 23 there was also P1000, which means the self-tests hadn't finished. None of them points to the idle.
2. **Checked the throttle position sensor.** It read 16.1% closed, which is about 0.8 V on a 5 V supply, and swept to 92.2% wide open. I took that as good and left the new sensor in its box.
3. **Read the fuel trims with the engine warm.** On July 6 the coolant was steady at 97 °C. Long-term trim was up to +18.8% at idle, and total trim was about +10 to +12% while revving. I didn't hold a steady engine speed for the second reading.
4. **Read that as a possible vacuum leak.** High positive trim means the computer is adding fuel, and more at idle than at speed fits air getting in after the airflow sensor. I suspected the PCV hose or elbow, but the planned leak search wasn't done.
5. **Replaced the IAC valve on August 26,** using the BWD valve and the flat gasket from its box. I couldn't reproduce the high idle or the stall after that.

An earlier set of readings, taken at 58 to 72 °C, wasn't usable for this. The engine wasn't fully warm and wasn't yet running on its oxygen sensor.

## The new problem

With the BWD valve in, the revs hung for about a second when the clutch was pressed after harder acceleration. By September 12 the car also sometimes didn't slow down when coasting in gear. That lasted two or three seconds and cleared with a bump or a tap on the pedal. It never happened in neutral.

These didn't help or found nothing:

- Cleaning the throttle position sensor and the airflow sensor with electronic cleaner.
- Cleaning the throttle cable, linkage and return spring with WD-40, then using white lithium grease.
- Moving the throttle plate by hand with the engine off. It didn't catch.
- Checking the cruise control, which worked normally.
- A drive with the scan tool connected. It didn't catch the fault.

![Throttle position sensor held between two fingers, marked CTS 2M5U 9B989.](media/throttle-position-sensor.webp)

*September 12, 2026. The throttle position sensor, off for cleaning.*

Then I tried different seals on the BWD valve:

| Seal | Result |
| --- | --- |
| Flat gasket alone | Revs hung |
| Flat gasket with the original molded seal on top | Better |
| Original molded seal alone, September 13 | Noticeably worse |

The result changed with the seal, which pointed at the valve and its joint with the engine. I ordered the Motorcraft valve and seal and stopped working on the BWD one.

![Figure-eight rubber seal made of two joined O-rings with a small tab at one end.](media/original-seal.webp)

*August 26, 2026. The original molded seal.*

![Black plastic mounting face on the engine with the molded seal sitting in the grooves around the two ports, and fibres of torn gasket around the edges.](media/seal-in-groove.webp)

*September 13, 2026. The seal sits in a groove around each port. The fibres around the edge are from the torn flat gasket.*

The two flanges are different. The Motorcraft face is flat around the ports, with two small pockets. The BWD face has large pockets that come close to the ports. A visible spring on a shaft in the BWD port was another difference. The likely explanation is that the molded seal was never meant for the BWD face, but I didn't test for air getting in, so that isn't proven. The movement of the valve itself could also have been part of it.

## Fitting the valve

I didn't write down each step, so this is **a reference procedure** and not a record of what I did.

1. **Let the engine cool and switch the ignition off.**
2. **Unplug the valve.** Release the connector lock and pull on the connector body, not the wires.
3. **Remove the two bolts and lift the valve off.** Watch for the old seal, which can stay in the grooves.
4. **Clean off all the old gasket.** Keep the pieces out of the ports, because they lead into the engine. Use plastic or a cloth on a plastic mounting face, not a metal scraper.
5. **Compare the old and new valves:** port size, bolt holes, connector and the flat area around the ports.
6. **Seat a new molded seal in the grooves.** Use the seal made for that valve, and don't stack it with a flat gasket.
7. **Fit the valve and tighten the two bolts evenly.** The sources I found disagree on the torque, so check the workshop manual for your engine. I didn't record the bolt size or the torque I used. The bolts go into brass inserts in plastic, so they are easy to overtighten.
8. **Reconnect the valve, start the engine and listen for a hiss** around the joint.
9. **Let the idle relearn if the battery was disconnected.** The 2003 owner's manual (page 171) says to set the parking brake, use neutral, switch the accessories off and warm the engine up. Let it idle for a minute, switch the A/C on, let it idle for another minute, then drive at least 16 km.

If a fast idle doesn't slow down as the engine warms up, the owner's manual says to have the car checked (page 108).

## For next time

- Don't rely on the parts database alone. Look at the engine side before ordering. A groove means a molded seal.
- Compare the valve faces side by side before fitting a cross-referenced part.
- Do the vacuum leak search before buying parts. The fuel trims pointed to it in July.

## How it was checked, and how it is holding up

On September 19, 2026, the idle and stalling problem was gone and the car ran well. The hanging revs and the trouble slowing down in gear both stopped once the correct Motorcraft valve was in. The fuel trims weren't read again. Reading them at a warm idle would show whether the engine is still adding extra fuel.

## Files

No design or project files exist for this article.

## Not recorded

- The date and odometer reading when the Motorcraft valve went in.
- Fuel trims after the repair.
- Whether there was ever a second air leak, such as at the PCV hose.
