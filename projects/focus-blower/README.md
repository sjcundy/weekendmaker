# 2003 Ford Focus heater fan stuck on high, even when switched off

On November 18, 2026, the heater fan in my son's 2003 Ford Focus ran at full speed in every position, including OFF. The knob still clicked normally, and the temperature and vent controls worked. The fan only stopped when the ignition was switched off.

The fan switch had already been replaced once, with one I bought in September 2025. Unplugging it showed that it wasn't the cause this time. Wires had broken through the heat shrink on two or three connectors from an earlier repair and were touching each other. I remade the joints the same day, and all the speeds and OFF work again.

## Applies to

- **The car:** 2003 Ford Focus SE wagon, 2.0 L DOHC Zetec, with a rotary fan knob and manual heater controls.
- **How to tell yours matches:** the fan runs at full speed with the knob at OFF, and stops with the ignition.
- **Not the same fault:** if only the lower speeds are missing, the fan resistor is the more common cause.

## Parts and tools

| Item | Details | Status |
| --- | --- | --- |
| Heat-shrink solder-seal butt connectors | Wirefy. The kits I have are red for 22 to 18 AWG, blue for 16 to 14 AWG and yellow for 12 to 10 AWG | Used. I didn't note the size |
| Fan switch | Sold for the 2000 to 2013 Focus as a replacement for Ford YS4Z-18578-AB, $24.18. Ordered September 7, 2025 | Fitted before this fault, date not recorded. Not part of this repair |
| Electrical tape | Around each wire and joint separately | Used |
| Heat source | Hot enough to melt the solder ring and shrink the sleeve | I didn't note which one |

A solder-seal connector is a clear heat-shrink sleeve with a ring of low-temperature solder in the middle.

## Finding the fault

1. **Noted when it stopped.** The fan went off with the ignition, so its normal power feed was still being switched by the key.
2. **Ruled out a separate fan relay.** The fuse table in the 2003 owner's manual (page 134) lists a 40 A fuse for the heater fan, number 64, and an ignition relay. It doesn't list a relay just for the fan.
3. **Ruled out the resistor as the likely cause.** A failed resistor normally takes away the lower speeds. It doesn't make the fan run at OFF. That left the switch or the wiring.
4. **Unplugged the fan switch and turned the key on.** The fan still ran on high, so power was reaching the high-speed circuit without going through the switch.
5. **Followed the wires back from the switch connector.** Wires had broken through two or three of the larger solder-seal connectors and were touching. That fed the high-speed circuit around the switch.

Step 4 is the test to do first. It takes the switch out of the circuit without buying one.

## Why the joints failed

The control had shorted a few years earlier, and the connector to it was replaced. The joints that failed were from that repair. A new switch doesn't help when the fault is in the wires behind its connector.

These are likely reasons. I didn't test them:

- The sleeves were too big for the wire.
- The solder hadn't flowed fully.
- The joints were bundled side by side, so once wires came through they could touch.

## The repair

1. **Remade the failed joints** with new Wirefy solder-seal connectors, and made sure the solder flowed fully this time.
2. **Wrapped each wire and joint separately** in electrical tape.
3. **Left the wires loose,** not bundled together.
4. **Tested every speed and OFF.** All of them worked.

*Reference:* the general steps for this type of connector, from the [RS guide to solder sleeves](https://uk.rs-online.com/web/content/discovery/ideas-and-advice/guide-to-solder-sleeves):

1. Switch the power off. For this job I would also disconnect the battery, because the fan circuit has a 40 A fuse.
2. Pick the sleeve for the wire size and strip the ends.
3. Slide the sleeve on and put the bare wires in contact, with the solder ring over them.
4. Heat it until the solder melts and flows into the wire and the sleeve shrinks tight.
5. Let it cool without moving it.
6. Look through the sleeve. The solder should be fully melted, the sleeve tight, and nothing charred.

Stagger the joints along the wires so two can't sit side by side. The [low-voltage wiring page](../../bench/tracing-low-voltage-wiring.md) covers what to check before reconnecting.

## If it comes back

- Use crimped, uninsulated butt connectors under adhesive-lined heat shrink. The fan draws a lot of current on high, and a crimp doesn't depend on solder.
- Check the switch and its connector for melted plastic or dark pins.
- Check whether the fan motor turns freely. A dragging motor draws more current.

*Reference:* a [Hella bulletin](https://www.hella.com/tibi/bi/en/electrics/bi_en_electrics_ford_focus_blower_motor_inoperative.pdf) describes a melted fan switch connector on early Focus models. It blames a poor connection at the switch, together with the high current. Its fix is a new connector and a modified switch, reached by removing the radio and then the heater control bezel. It covers cars built up to the middle of 2000, so it isn't about this one, but the way in and the warning signs are useful.

If you smell melting plastic or see smoke from the dash, switch the ignition off and don't use the fan until the connector has been checked.

## How it was checked, and how it is holding up

All the fan speeds and OFF worked on November 18, 2026, after the repair. I haven't recorded a later check.

## Files

No design or project files exist for this article.

## Not recorded

- Which wires had shorted, by colour or pin.
- The connector size and wire size.
- The trim removal steps and screw sizes.
- Photos of the failed joints or the repair.
- The date the replacement switch was fitted, and what was wrong with the one before it.
- The odometer reading.
