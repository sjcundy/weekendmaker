# 3D printed stands for 1/6-scale statue heads

My brother collects statues, and many of them come with extra heads for a different look. He had nowhere to put the spares where they wouldn't roll around and get scuffed. In April 2022 I designed a small block that holds one head and slides onto the next block, so the row can grow. I also used it to try out dovetail joints and clearances.

![Green printed stands holding spare statue heads in a row.](media/installed-stands.webp)

*April 30, 2022. The stands in his display.*

## Applies to

- **Scale:** 1/6-scale statue heads.
- **Neck:** the socket is 22 mm across and 21.5 mm deep, with a post in the middle. The neck has to fit inside the socket, and it needs a hollow at least 7.5 mm wide if it is going to drop over the post. Measure yours first.

## Design dimensions

![Top view and cross-section of a stand, showing the 43 mm block, 48.16 mm over the tails, 22 mm socket and 7.5 mm post.](media/dimensions.svg)

*Drawn from the v5 print file. I haven't measured a printed stand.*

| Feature | Design size |
| --- | --- |
| Block | 43 × 43 × 43 mm |
| Overall width over the tails | 48.16 mm |
| Neck socket | 22 mm across, 21.5 mm deep |
| Post in the socket | 7.5 mm across, 6 mm high, with a round top |
| Dovetail tail, on two opposite sides | 2.6 mm deep, 11.3 mm at the widest, 8.5 mm at the neck |
| Dovetail socket, on the other two sides | 2.8 mm deep, 12.6 mm at the widest, 9.15 mm at the opening |
| Gap at the neck of the joint | About 0.7 mm in total, or 0.35 mm on each side |

## Materials and printer

| Item | What I used |
| --- | --- |
| Printer | Elegoo Neptune 2S with a 0.4 mm nozzle |
| Filament | Green 1.75 mm AMZ3D PLA |
| Slicer | Cura, with a modified CHEP FF profile |

## Print and fit

1. Measure the neck of the head and compare it with the socket.
2. Slice the block with the socket facing up. The dovetails then run straight up and don't need support.
3. Use the saved settings below as a starting point. The project was saved with a black Overture PLA profile, so check the temperature for your own filament.

   | Saved Cura setting | Value |
   | --- | --- |
   | Layer height | 0.28 mm, including the first layer |
   | Line width | 0.45 mm |
   | Wall thickness | 0.9 mm |
   | Top and bottom | 3 layers each |
   | Infill | 25% cubic |
   | Temperatures | 200 °C nozzle, 60 °C bed |
   | Speed | 60 mm/s print, 50 mm/s outer wall, 25 mm/s first layer |
   | Retraction | 6 mm |
   | Supports and bed adhesion | None |

4. Print two blocks. Turn one a quarter turn from the other, so a tail faces a socket.
5. Line up the bottom of one tail with the top of the socket and slide it down until both blocks sit flat.
6. Check that they slide without force and come apart again. If they are tight or loose, change the clearance in the Fusion file and print another pair.
7. Try the head on one block before you print the rest.

Mine fit together well. A tail only fits a socket, so every second block in a straight row is turned a quarter turn. The same joint lets you branch off to the side.

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Interlocking Statue Head Mounts v5.3mf](files/Interlocking%20Statue%20Head%20Mounts%20v5.3mf) | Cura project | v5, April 14, 2022 | One stand, ready to slice |
| [Statue Head Mounts 1-6 Scale v5.f3d](files/Statue%20Head%20Mounts%201-6%20Scale%20v5.f3d) | Fusion | v5 | Editable design. It matches the print file |

I also posted it on [Printables](https://www.printables.com/model/185498-interlocking-16-scale-statue-head-mounts) and [Thangs](https://thangs.com/designer/sjcundy/3d-model/Interlocking%20Statue%20Head%20Mounts%20v5.3mf-61454).

## Not recorded

- Which revision is in the photo. The v5 file was saved about two weeks before it, so it probably is v5.
- The exact fit of the printed joint, and which heads fit the socket.
