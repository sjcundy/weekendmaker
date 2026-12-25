# ASUS Vivobook 16 (X1605P) battery replacement: C31N2201

A family member's ASUS Vivobook 16 needed a new battery. The old one was only holding a little under 70% of its original capacity, and it didn't last long unplugged. I ordered a new pack from ASUS on December 3, 2026, fitted it on December 13 and closed the repair the next day. The laptop charges and runs unplugged.

I filmed the job from above, so the steps below are what I did. Where I'm going by the ASUS guides instead, I say so.

![Open laptop with a black ASUS battery across the middle, its cable plugged into the green main board above.](media/pack-and-connector.webp)

*December 3, 2026. The original pack. Its plug is on the main board above the battery, just left of the SSD. I covered the serial labels.*

## Applies to

- **Laptop:** ASUS Vivobook 16, chassis X1605P, retail model X1605PA-TS51-CB.
- **Battery:** ASUS C31N2201, 11.55 V, 42 Wh.
- **Part number:** I ordered 0B200-04260000, which is also the number on the original. The label on the one that came says 0B200-04260200. It has a different maker, but the model, voltage and capacity are the same, and it fits and works.
- **How to check yours:** the model is on the bottom of the laptop and the battery model is printed on the pack. Other X1605 versions can use a different battery, so match the label, the plug and the screw positions.

**If the case or trackpad is bulging, shut the laptop down, unplug it and don't open it.** ASUS says to have it [serviced](https://www.asus.com/ca-en/support/faq/1038475/).

![Close view of the battery label showing 11.55 V, 42 Wh and model C31N2201.](media/pack-label.webp)

*The label on the original pack.*

## Parts, materials and tools

| Item | Details | Status |
| --- | --- | --- |
| [Battery, 0B200-04260000](https://partshop.asus.com/ca-en/0b200-04260000.html) | C31N2201, from the ASUS Parts Shop in Canada | Bought and fitted |
| #1 Phillips screwdriver | For the cover and battery screws | In my repair notes |
| Plastic opening pick or spudger | Must not conduct electricity | In my repair notes |
| Magnetic screw tray | Keeps each row of screws apart. A drawing on paper works too | Used |

| Cost in December 2026 | CA$ |
| --- | ---: |
| Battery | 40.23 |
| Shipping | 29.25 |
| Tax | 8.34 |
| **Total** | **77.82** |

It shipped the day after I ordered it.

## Steps

*The page numbers are for the two ASUS guides in [Files](#files).*

### 1. Open the laptop

1. Shut Windows down fully. Don't use sleep. Unplug the charger and everything else. (ASUS)
2. Close the lid and turn the laptop over on a soft mat, with the hinge away from you.
3. Remove the 10 cover screws: three along the hinge, three across the middle and four along the front edge. They aren't all the same length, so keep each row apart. I used three sections of a magnetic tray.
4. Release the clips one at a time and lift the cover off. I started at the hinge. The ASUS guide starts at the front edge. (Self-repair guide, pages 5 to 8)

### 2. Unplug the battery first

Do this before you touch anything else inside.

1. Slide the metal retainer on the plug with the plastic tool, in the direction the guide shows. (ASUS)
2. Push on the plastic plug and not on the wires. Free the side with the **red** wires first. (Self-repair guide, page 10)

### 3. Change the pack

1. Remove the four battery screws. With the hinge away from you, they are at the upper left, the upper right, the top edge left of centre and the bottom edge left of centre. Two more holes on the battery had no screws in them on this laptop.
2. Lift the pack out. Don't bend it or pry under it with metal.
3. Put the two packs side by side. Compare the model, voltage, plug and screw holes.
4. Move the cable from the old pack to the new one. Mine came without a cable, so don't get rid of the old pack before you check. (Service manual, pages 17 to 21)
5. Set the new pack in place and put the four screws back where they came from.

### 4. Reconnect and close

1. Plug in the side with the **black** wires first, then close the retainer. (Self-repair guide, pages 13 and 14)
2. Check that no speaker or antenna wire is pinched. (ASUS)
3. Refit the cover and the 10 screws, each row in its own place.

![The new black ASUS battery screwed in place, with its cable plugged into the green main board above it.](media/new-battery-fitted.webp)

*December 13, 2026. The new pack fitted and plugged in, with the old cable. I covered the codes.*

## Check it

1. Plug in the charger and start the laptop.
2. Check that Windows shows the battery is charging.
3. Unplug the charger for a short time. The laptop should stay on.

I marked the charging and unplugged checks as done on December 14. I didn't record the battery percentage or how long it ran.

To record more than that, open a command prompt and run `powercfg /batteryreport`. It saves a page with the design capacity and the full charge capacity.

Take the old pack to a battery recycler. Don't put it in the garbage.

## Files

No design or project files exist for this article. These are the ASUS guides.

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [X1605PA customer self-repair guide](https://dlcdnets.asus.com/pub/ASUS/nb/X1605PA/X1605PA_Customer_Self_Repair_Guide_20221118.pdf) | PDF | November 18, 2022 | Left out: third party, linked. Cover, battery plug and reassembly. |
| [X1405, X1505 and X1605 service manual](https://dlcdnets.asus.com/pub/ASUS/nb/X1605PA/E20309_X1405_X1505_X1605_SM_WEB.pdf) | PDF | E20309 | Left out: third party, linked. Battery swap and cable transfer. |
