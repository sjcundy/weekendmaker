# ASUS Vivobook 16 (X1605P) battery replacement: C31N2201

A family member's ASUS Vivobook 16 needed a new battery. The old one was only holding a little under 70% of its original capacity, and it didn't last long unplugged. I ordered the same pack from ASUS on December 3, 2026, fitted it and closed the repair on December 14. The laptop charges and runs unplugged.

I didn't write down my own steps. The steps below are the ones I put together from the ASUS guides for this repair.

![Open laptop with a black ASUS battery across the middle, its cable plugged into the green main board above.](media/pack-and-connector.webp)

*December 3, 2026. The original pack. Its plug is on the main board above the battery, just left of the SSD. I covered the serial labels.*

## Applies to

- **Laptop:** ASUS Vivobook 16, chassis X1605P, retail model X1605PA-TS51-CB.
- **Battery:** ASUS C31N2201, part number 0B200-04260000, 11.55 V, 42 Wh.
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
| Paper | Draw where each screw came from | In my repair notes |

| Cost in December 2026 | CA$ |
| --- | ---: |
| Battery | 40.23 |
| Shipping | 29.25 |
| Tax | 8.34 |
| **Total** | **77.82** |

It shipped the day after I ordered it.

## Steps

*Reference: all of these come from ASUS. The page numbers are for the two guides in [Files](#files).*

### 1. Open the laptop

1. Shut Windows down fully. Don't use sleep.
2. Unplug the charger and everything else.
3. Close the lid and turn the laptop over on something soft.
4. Remove the cover screws and lay them out on your drawing.
5. Start at the front edge and release the clips one at a time with the plastic pick. Then lift the cover. (Self-repair guide, pages 5 to 8)

### 2. Unplug the battery first

Do this before you touch anything else inside.

1. Slide the metal retainer on the plug with the plastic tool, in the direction the guide shows.
2. Push on the plastic plug and not on the wires. Free the side with the **red** wires first. (Self-repair guide, page 10)

### 3. Change the pack

1. Remove the battery screws and lift the pack out. Don't bend it or pry under it with metal.
2. Put the two packs side by side. Compare the model, voltage, plug and screw holes.
3. If the new pack came without a cable, move the old one over.
4. Set the new pack in place and put the screws back. (Service manual, pages 17 to 21)

### 4. Reconnect and close

1. Plug in the side with the **black** wires first, then close the retainer.
2. Check that no speaker or antenna wire is pinched.
3. Refit the cover and the screws. (Self-repair guide, pages 13 and 14)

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

## Not recorded

- Whether the new pack came with its own cable.
- The number, size and position of the screws.
- A photo with the new pack fitted.
