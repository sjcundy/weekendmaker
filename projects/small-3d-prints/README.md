# Four small 3D prints: statue head stands, spool clip, Voltbike bracket and charger stand

I got my first 3D printer in spring 2022, and these are four of the small things I designed that April. All four have print files and an editable Fusion design, so you can change the sizes to suit yours.

## Applies to

| Print | Made for | Measure this first |
| --- | --- | --- |
| [Statue head stands](#statue-head-stands) | Spare 1/6-scale statue heads | The neck. The socket is 22 mm across with a 7.5 mm post |
| [Filament spool clip](#filament-spool-clip) | A 200 mm spool on a shelf rail | The rail. The slot is 16 mm high and 47.75 mm deep |
| [Voltbike light bracket](#voltbike-light-bracket) | The front light on an older Voltbike e-bike | The frame slot and the toothed light joint |
| [Wireless charger stand](#wireless-charger-stand) | A round VITAL charging pad | The pad. The recess is 99.2 mm across and 6.7 mm deep |

The sizes on this page are from the design and print files. I haven't measured the printed parts.

## Printer and settings

I printed them on an Elegoo Neptune 2S with a 0.4 mm nozzle, in PLA, and sliced them in Cura. These are the settings saved in the project files. Use them as a starting point.

| Saved Cura setting | Value |
| --- | --- |
| Layer height | 0.28 mm, including the first layer. See the [bracket](#voltbike-light-bracket) for its other setting |
| Line width | 0.45 mm |
| Wall thickness | 0.9 mm |
| Top and bottom | 3 layers each |
| Infill | 25% cubic |
| Nozzle | 205 °C for the spool clip, 200 °C for the others |
| Bed | 60 °C |
| Speed | 60 mm/s print, 50 mm/s outer wall, 25 mm/s first layer |
| Retraction | 6 mm |
| Supports | None |

The spool clip and bracket were black 1.75 mm Overture PLA. The stands and the charger ring were green 1.75 mm AMZ3D PLA, but their projects were saved with the Overture profile, so check the temperature for your own filament.

## Statue head stands

My brother collects statues, and many come with extra heads for a different look. He had nowhere to put the spares where they wouldn't roll around and get scuffed. Each block holds one head and slides onto the next with a dovetail, so the row can grow.

![Green printed stands holding spare statue heads in a row.](media/statue-stands.webp)

*April 30, 2022. The stands in his display.*

![Top view and cross-section of a stand, showing the 43 mm block, 48.16 mm over the tails, 22 mm socket and 7.5 mm post.](media/statue-stands-dimensions.svg)

*Drawn from the v5 print file.*

| Feature | Design size |
| --- | --- |
| Block | 43 × 43 × 43 mm, or 48.16 mm over the tails |
| Neck socket | 22 mm across, 21.5 mm deep |
| Post in the socket | 7.5 mm across, 6 mm high, with a round top |
| Dovetail tail, on two opposite sides | 2.6 mm deep, 11.3 mm at the widest, 8.5 mm at the neck |
| Dovetail socket, on the other two sides | 2.8 mm deep, 12.6 mm at the widest, 9.15 mm at the opening |
| Gap at the neck of the joint | About 0.35 mm on each side |

1. Measure the neck. It has to fit inside the socket, and it needs a hollow at least 7.5 mm wide to drop over the post. I didn't record which heads fit.
2. Print two blocks with the sockets facing up. The dovetails then run straight up and don't need support.
3. Turn one block a quarter turn, so a tail faces a socket. Slide it down until both sit flat.
4. Check that they slide without force and come apart again. If not, change the clearance in the Fusion file.
5. Try the head on one block before you print the rest.

Mine fit together well. Every second block in a straight row is turned a quarter turn, and the same joint lets you branch off to the side.

[Print and design files](#files) · [Printables](https://www.printables.com/model/185498-interlocking-16-scale-statue-head-mounts) · [Thangs](https://thangs.com/designer/sjcundy/3d-model/Interlocking%20Statue%20Head%20Mounts%20v5.3mf-61454)

## Filament spool clip

My filament rolls could just sit on an old DVD shelf, but I wanted a steadier place for them. This clip slides onto the front rail and gives each roll a curved seat. It can also sit on a flat surface.

![Two black clips on the front rail of a wooden shelf, holding a green spool and a white spool side by side.](media/spool-clip.webp)

*April 29, 2022. Two clips on the front rail, one for each spool.*

![Cross-section of the clip showing a 16 mm slot height, 47.75 mm slot depth, 70.2 mm overall depth and 26.9 mm height.](media/spool-clip-dimensions.svg)

*Drawn from the 72 mm wide print file.*

| Feature | Design size |
| --- | --- |
| Slot | 16 mm high, 47.75 mm deep at the top and bottom edges. The back is slightly curved |
| Seat | 100 mm radius, for a 200 mm spool up to 68 mm wide |
| Overall, single width | 71.9 × 70.2 × 26.9 mm |
| Overall, earlier wide version | 90.4 × 70.2 × 26.9 mm |
| Wall thickness | 1.96 mm |
| Screw hole | 7.9 mm at the outside, tapering to about 5.8 mm. Meant for a #8 countersunk wood screw |

1. Measure your rail and your widest spool. The slot has no clearance added to it.
2. To change the size, edit `shelf_height`, `shelf_depth`, `spool_radius` and `spool_width` in Fusion.
3. Print one, standing on its end as it is saved. The slot then runs straight up and doesn't need support inside it.
4. Slide the open end on until the rail reaches the back of the slot. The closed, rounded end faces the front.
5. Set a full spool in the seat and check that the clip stays put. If it moves, use the screw hole underneath. Mine held without a screw.

My listings used to say it fits ½ × 1 inch wood. That was wrong, and I've corrected them. The shelf is gone now, so I can't tell you what the rail measured.

[Print and design files](#files) · [Printables](https://www.printables.com/model/183345-filament-spool-retainer-clip) · [Thangs](https://thangs.com/designer/sjcundy/3d-model/Filament%20Spool%20Retainer%20Clip.3mf-64488)

## Voltbike light bracket

My dad picked up an older Voltbike e-bike that had been crashed on its first outing, which broke the front light. My kids and I rode it for a couple of years and I could never find a replacement bracket, so I learned the basics of Fusion 360 and made one. It sits on the front of the frame above the fender and holds the light at the end of its arm.

![Two views of the bracket model, an L-shaped arm with a slot in one leg and a toothed ring for the light at the other end.](media/voltbike-bracket.webp)

*Rendered from the print file. I don't have a photo of the bracket on the bike.*

![Side profile of the bracket, 60 by 51.5 mm, with an 11 mm leg, 12 mm arm, 8.5 mm lip and a nut pocket 7 mm across flats.](media/voltbike-bracket-dimensions.svg)

*Drawn from the v2 print file.*

| Feature | Design size |
| --- | --- |
| Overall | 60 × 51.5 × 21 mm |
| Lip at the bottom of the leg | 8.5 mm long, 1.5 mm thick |
| Height inside the arm | 38 mm |
| Slot in the leg | 6 × 16.25 mm. I think this is for the frame bolt |
| Back of the leg | Hollowed by about 1.5 mm. I think that was to sit against the round frame |
| Light joint | 15 mm across |
| Ring of teeth | 11.5 mm outside, 9 mm inside, with a 6 mm sleeve through it |
| Bolt hole for the light | 4.4 mm |
| Nut pocket | 7 mm across flats, 3.8 mm deep |

*Reference:* the hole and pocket are the right size for an M4 bolt and nut. I didn't record what I used, or the bike's model and year. I can't tell you which other models it fits.

1. Compare the slot, the lip and the light joint with your bike. Do this with the bike standing still and switched off.
2. Print it lying on its side as it is saved, with the nut pocket on the bed and the teeth facing up. The saved project uses 0.28 mm layers and my listing says 0.20 mm. I don't know which one I used. I'd go with 0.20 mm, because the teeth are small.
3. Bolt the leg to the frame through the slot. Slide it up or down to clear the fender, then tighten it.
4. Put the nut in the pocket, fit the light against the teeth, set its angle and tighten the bolt.
5. **Turn the handlebars fully both ways.** Check that nothing touches the light, the bracket or the wire.
6. **Check the bolts and look for cracks** after the first ride, and now and then after that.

*Reference:* PLA goes soft in a hot car or strong sun and gets brittle over time. PETG or ASA would be a better choice for a part that lives outside. I didn't record how long mine lasted.

The teeth are larger than the ones on the original. They still grip well enough to keep the light from slipping once the bolt is tight.

[Print and design files](#files) · [Printables](https://www.printables.com/model/183241-voltbike-front-light-mount-for-voltbike-e-bike) · [Thangs](https://thangs.com/designer/sjcundy/3d-model/Voltbike%20e-Bike%20Front%20Light%20Mount%20v2.3mf-61446)

## Wireless charger stand

My brother had a round VITAL Fabric Wireless Charger from The Source, and we thought it would look good set into something. I designed a stand shaped like the Green Lantern ring. It worked out better than planned, because the pad glows green while the phone is charging.

![Phone resting on the green printed ring stand, with green light showing from the pad under it.](media/charger-stand.webp)

*April 12, 2022. A phone charging on the stand.*

![Cross-section of the ring, showing the 108.8 mm outside width, 99.2 mm recess, 89.6 mm opening and 17.4 mm height.](media/charger-stand-dimensions.svg)

*Drawn from the v2 print file.*

| Feature | Design size |
| --- | --- |
| Overall | 108.8 × 130.8 × 34.8 mm |
| Pad recess | 99.2 mm across, 6.7 mm deep |
| Ledge under the pad | 10.7 mm above the desk, with an 89.6 mm opening |
| Wall around the pad | 4.8 mm |
| Cable notch | 15 mm wide |
| Emblem | Raised 2 mm on the front face |

1. Measure your pad, where its cable comes out and where its light is. If the size is different, change `wirelesspad_diameter` and `wirelesspad_thickness` in Fusion.
2. The recess is the same size as my pad, with no clearance. If your print comes out tight, make the diameter a little bigger.
3. Print it with the ring flat on the bed. The underside of the ledge slopes, so it doesn't need supports.
4. Set the pad on the ledge from above, with its cable in the notch. **Don't force it, and make sure the cable isn't pinched.**
5. Plug it in and set a phone on it. Check that it shows it is charging.
6. *Reference:* **feel the pad and the phone after the first few minutes.** If either gets hotter than it did without the stand, stop using it. PLA starts to soften at around 60 °C.

This is a fan project. Green Lantern and its emblem belong to DC Comics.

[Print and design files](#files) · [Printables](https://www.printables.com/model/183346-green-lantern-ring-wireless-charger-stand) · [Thangs](https://thangs.com/designer/sjcundy/3d-model/Wireless%20Charger%20-%20Green%20Lantern%20Ring%20v2.3mf-61458)

## What I learned

- **Put the clearance in the model.** The dovetails have about 0.35 mm a side and slid together well. The charger recess has none.
- **Write down the size of the real part.** I didn't for the shelf rail, and now it's gone.

The clearances I use now are on the [test-fitting page](../../bench/test-fitting-printed-parts.md).

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Interlocking Statue Head Mounts v5.3mf](files/Interlocking%20Statue%20Head%20Mounts%20v5.3mf) | Cura project | v5, April 14, 2022 | One statue head stand, ready to slice |
| [Statue Head Mounts 1-6 Scale v5.f3d](files/Statue%20Head%20Mounts%201-6%20Scale%20v5.f3d) | Fusion | v5 | Editable stand. It matches the print file |
| [Filament Spool Retainer Clip.3mf](files/Filament%20Spool%20Retainer%20Clip.3mf) | Cura project | v4, April 30, 2022 | Single width spool clip, 71.9 mm. Start with this one |
| [Spool Stand - wide 2022-04-27.3mf](files/Spool%20Stand%20-%20wide%202022-04-27.3mf) | Cura project | April 27, 2022 | Earlier wide spool clip, 90.4 mm |
| [Filament Spool Stand v5.f3d](files/Filament%20Spool%20Stand%20v5.f3d) | Fusion | v5 | Editable spool clip |
| [Voltbike e-Bike Front Light Mount v2.3mf](files/Voltbike%20e-Bike%20Front%20Light%20Mount%20v2.3mf) | Cura project | v2, April 14, 2022 | Light bracket, ready to slice |
| [e-Bike Front Light Mount v2.f3d](files/e-Bike%20Front%20Light%20Mount%20v2.f3d) | Fusion | v2 | Editable bracket. It matches the print file |
| [Wireless Charger - Green Lantern Ring v2.3mf](files/Wireless%20Charger%20-%20Green%20Lantern%20Ring%20v2.3mf) | Cura project | v2, April 14, 2022 | Charger stand, ready to slice |
| [Wireless Charger - Green Lantern Ring v2.f3d](files/Wireless%20Charger%20-%20Green%20Lantern%20Ring%20v2.f3d) | Fusion | v2 | Editable charger stand. It matches the print file |
