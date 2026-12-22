# A filament spool clip for an old DVD shelf

My filament rolls could just sit on an old DVD shelf, but I wanted a steadier place for them. In April 2022 I designed a clip that slides onto the front rail and gives each roll a curved seat. I could add more clips as the shelf filled. The two in the photo held a green roll and a white roll side by side without a screw.

![Two black clips on the front rail of a wooden shelf, holding a green spool and a white spool side by side.](media/figure-01.webp)

*April 29, 2022. Two clips on the front rail, one for each spool.*

## Applies to

- **Rail:** the slot is 16 mm high and 47.75 mm deep in the design. Measure your own rail before printing.
- **Spool:** the seat is a 100 mm radius, for a 200 mm spool. The design allows for a spool 68 mm wide.
- **Flat surfaces:** the clip can also just sit on a flat surface.

My original listings say the clip fits ½ × 1 inch wood. That doesn't match the design or either print file, so don't use it to check your rail. I never recorded the actual size of the rail or the shelf's model, and the shelf is gone now.

## Design dimensions

![Cross-section of the clip showing a 16 mm slot height, 47.75 mm slot depth, 70.2 mm overall depth and 26.9 mm height.](media/dimensions.svg)

*Drawn from the 72 mm wide print file. These are design dimensions. I haven't measured a printed clip.*

| Feature | Design size |
| --- | --- |
| Slot height | 16 mm |
| Slot depth | 47.75 mm at the top and bottom edges. The back of the slot is slightly curved |
| Overall size, single width | 71.9 mm wide, 70.2 mm deep, 26.9 mm high |
| Overall size, earlier wide version | 90.4 mm wide, 70.2 mm deep, 26.9 mm high |
| Wall thickness | 1.96 mm, which is seven 0.28 mm layers |
| Screw hole | 7.9 mm at the outside face, tapering to about 5.8 mm at the slot. Meant for a #8 countersunk wood screw |

The slot size has no separate clearance added to it in the design. If your rail is 16 mm or close to it, print one clip and try it before you make a row.

## Materials and printer

| Item | What I used |
| --- | --- |
| Printer | Elegoo Neptune 2S with a 0.4 mm nozzle |
| Filament | Black 1.75 mm Overture PLA |
| Slicer | Cura, with a modified CHEP FF profile |
| Screw | None. The hole takes a #8 wood screw, but the clips stayed where I wanted them |

## Print and fit one

1. Measure the height and depth of your rail and the width of your widest spool.
2. Change the sizes if you need to. In Fusion they are the parameters `shelf_height`, `shelf_depth`, `spool_radius` and `spool_width`.
3. Slice the 72 mm wide file. Both saved projects stand the clip on one end, so the slot runs straight up and doesn't need support inside it.
4. Use the saved settings below as a starting point.

   | Saved Cura setting | Value |
   | --- | --- |
   | Layer height | 0.28 mm, including the first layer |
   | Line width | 0.45 mm |
   | Wall thickness | 0.9 mm |
   | Top and bottom | 3 layers each |
   | Infill | 25% cubic |
   | Temperatures | 205 °C nozzle, 60 °C bed |
   | Speed | 60 mm/s print, 50 mm/s outer wall, 25 mm/s first layer |
   | Retraction | 6 mm |

5. Slide the open end onto the rail until the rail reaches the back of the slot. The closed, rounded end faces the front.
6. Set a full spool in the seat and check that the clip stays put. If it moves, use the screw hole underneath.
7. Print the rest once the first one fits.

## What I learned

The clips held on the rail without the screw, so I left the screws out. I kept two versions. The wide one was saved on April 27, 2022 and the single width one on April 30. The clips in the photo are each about one spool wide, so I think they are the single width version, but the photo is a day older than that file.

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Filament Spool Stand v5.f3d](files/Filament%20Spool%20Stand%20v5.f3d) | Fusion | v5 | Editable design with the parameters above |
| [Filament Spool Retainer Clip.3mf](files/Filament%20Spool%20Retainer%20Clip.3mf) | Cura project | v4, April 30, 2022 | Single width clip, 71.9 mm. Start with this one |
| [Spool Stand - wide 2022-04-27.3mf](files/Spool%20Stand%20-%20wide%202022-04-27.3mf) | Cura project | April 27, 2022 | Earlier wide clip, 90.4 mm. From my original ZIP |

I also posted the clip on [Printables](https://www.printables.com/model/183345-filament-spool-retainer-clip) and [Thangs](https://thangs.com/designer/sjcundy/3d-model/Filament%20Spool%20Retainer%20Clip.3mf-64488).

## Not recorded

- The measured size of the rail and of a printed clip. The shelf is gone, so I can't give the real clearance.
- How well the clip fits spools wider than 68 mm or larger than 200 mm.
- How long the clips lasted. The only photo is from April 29, 2022. I've since thrown out the shelf and don't use the clips anymore.
