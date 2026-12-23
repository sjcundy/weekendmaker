# 3D printed drawer organizer: parametric grid and bins

My desk drawers were a mess, so in April 2022 I made a printed grid for the bottom of a drawer and a set of bins that sit in it. The bins stay put, and I can lift them out and change the layout. I was also learning Fusion 360, and this gave me a practical reason to try a parametric design. My original inspiration was [Alexandre Chappel's printed assortment boxes](https://www.youtube.com/watch?v=CHFK5sY8ToE).

It worked for what I wanted. Once [Gridfinity](https://www.youtube.com/watch?v=ra_9zU-mnl8) took off, I had little reason to take my own system further.

![Labelled bins holding tape, sticky notes and cloths beside open grid cells in a desk drawer.](media/figure-01.webp)

*April 29, 2022. The drawer in use, with open grid cells on the right.*

## Applies to

- **Drawer:** a flat bottom, with room for whole 55 mm cells. The three grids are 110, 165 and 220 mm square, and you can lay several side by side.
- **Printer:** the large grid and the 4×4 bins need a bed of at least 220 × 220 mm.
- **Other systems:** these bins don't fit Gridfinity, which uses a 42 mm cell.

## Design dimensions

![Cross-section of a 35.25 mm bin in a two-cell grid, showing the 55 mm cell, 47.2 mm foot, 48.6 mm opening and a 0.7 mm gap on each side.](media/dimensions.svg)

*Drawn from the print files. I haven't measured a printed grid or bin.*

| Feature | Design size |
| --- | --- |
| Cell | 55 × 55 mm |
| Grid thickness | 3.2 mm, with 45° sides |
| Opening in each cell | 48.6 mm at the drawer bottom, 55 mm at the top |
| Bin foot | 47.2 mm at the bottom, widening at 45° to 55 mm at 3.9 mm high |
| Gap between foot and grid | 0.7 mm on each side |
| Bin walls and floor | 1.6 mm |
| Label ledge | 12 mm, along the front of the bin |

### Bin sizes

The first number in a file name is the width along the label. The second is the depth. So a 1×2 bin has its label on the short side, and a 2×1 bin has it on the long side.

| Group | Height | Sizes | Meant for |
| --- | --- | --- | --- |
| A0 | 35.25 mm | 1×1 to 4×4, 16 bins | Stacking two in place of one 65 mm bin |
| B0_C0 | 47.75 mm | 1×1 to 4×4, 16 bins | Stacking two in place of one 90 mm bin |
| A1 | 65 mm | 1×1 to 4×4, 16 bins | Single height |
| B1 | 90 mm | 1×1 to 4×4, 16 bins | Single height |
| C1 | 92.75 mm | 1×1 only | Stacking |
| C2 | 125 mm | 1×1 only | Single height |

Each short bin is half of the taller height plus 2.75 mm, to make up for the overlap when they stack. The shapes in the files overlap by 3.9 mm, which is less than that sum allows for. Two 35.25 mm bins should come to about 66.6 mm, not 65. Two 47.75 mm bins should come to about 91.6 mm, not 90. I worked those out from the files and haven't checked them on printed bins. Leave a couple of millimetres in a shallow drawer.

## Materials and printer

| Item | What I used |
| --- | --- |
| Printer | Elegoo Neptune 2S with a 0.4 mm nozzle |
| Filament | Black 1.75 mm Overture PLA. I also printed white bins, and some of the files are saved with white Eryone PLA |
| Slicer | Cura, with a modified CHEP FF profile |
| Glue | CA glue, to hold the grid to the drawer bottom |

## Print and install

1. Measure the inside of the drawer and divide the width and depth by 55 mm to see how many cells fit. Check the inside height against the bin table.
2. Print one small grid and one 1×1 bin first. Check that you are happy with the play at the base. If you aren't, change `clearance` in the Fusion file.
3. Pick a grid. The single-piece grids are the later version. Their files are dated after the drawer with the black grid was done, so I think its photos show the separate cells. The separate-cell plates print the same area as loose 55 mm squares, which you can use to fill odd spaces.
4. Slice the bins with the saved settings below. They print open side up.

   | Saved Cura setting | Value |
   | --- | --- |
   | Layer height | 0.28 mm, including the first layer |
   | Line width | 0.45 mm |
   | Wall thickness | 0.9 mm |
   | Top and bottom | 3 layers each |
   | Infill | 25% cubic |
   | Temperatures | 200 or 205 °C nozzle, depending on the file, 60 °C bed |
   | Speed | 60 mm/s print, 50 mm/s outer wall, 25 mm/s first layer |
   | Retraction | 6 mm |

5. Slice the single-piece grids with their own saved settings. They use Cura's Fine profile with 0.12 mm layers, a 0.2 mm first layer, 1.2 mm walls, 25% grid infill and a brim. The separate-cell plates use the 0.28 mm settings above.
6. Lay the grids in the drawer dry and set a bin across each seam to check that it sits flat.
7. Glue the grids down with a few small drops of CA glue.
8. Add the bins and label them.

![Black four by eight cell grid on the bottom of a wooden drawer, with a bottle of glue behind it.](media/glued-grid.webp)

*April 13, 2022. A 4 × 8 cell grid in the drawer, with the glue.*

![White printed bins of several sizes in a white drawer, holding sunglasses, pencils, rubber bands and paper clips.](media/white-bins.webp)

*May 14, 2022. White bins in another desk drawer, with the labels on their ledges. I blurred the cards in the wallet.*

## What I learned

- There is a fair bit of play at the base. The 0.7 mm gap on each side explains it. It didn't bother me in use, but I'd try a smaller gap on one bin and a small grid if I printed another set.
- Stacked bins come out shorter than the sum of their heights. I added the 35.25 and 47.75 mm bins for that reason.
- I'd measure two stacked bins before picking heights for a shallow drawer.

## Files

The label on each bin link is its width × depth in cells.

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Revised - Storage Grid and Bins v2.f3d](files/Revised%20-%20Storage%20Grid%20and%20Bins%20v2.f3d) | Fusion | v2, May 2, 2022 | Editable grid and bins. Start here to change a size |
| [Small 2×2](files/grids/Grid%20-%20Small%20-%202x2.3mf) · [Medium 3×3](files/grids/Grid%20-%20Medium%20-%203x3.3mf) · [Large 4×4](files/grids/Grid%20-%20Large%20-%204x4.3mf) | Cura project | May 2, 2022 | Single-piece grids, 110, 165 and 220 mm |
| [Small, separate cells](files/grids/Grid%20-%20Small%20-%202x2%20-%20separate%20cells.3mf) · [Medium, separate cells](files/grids/Grid%20-%20Medium%20-%203x3%20-%20separate%20cells.3mf) · [Large, separate cells](files/grids/Grid%20-%20Large%20-%204x4%20-%20separate%20cells.3mf) | Cura project | April 13, 2022 | Plates of 4, 9 or 16 loose cells |
| A0: [1×1](files/bins/A0%20-%2035.25mm%20-%201x1.3mf) · [1×2](files/bins/A0%20-%2035.25mm%20-%201x2.3mf) · [1×3](files/bins/A0%20-%2035.25mm%20-%201x3.3mf) · [1×4](files/bins/A0%20-%2035.25mm%20-%201x4.3mf) · [2×1](files/bins/A0%20-%2035.25mm%20-%202x1.3mf) · [2×2](files/bins/A0%20-%2035.25mm%20-%202x2.3mf) · [2×3](files/bins/A0%20-%2035.25mm%20-%202x3.3mf) · [2×4](files/bins/A0%20-%2035.25mm%20-%202x4.3mf) · [3×1](files/bins/A0%20-%2035.25mm%20-%203x1.3mf) · [3×2](files/bins/A0%20-%2035.25mm%20-%203x2.3mf) · [3×3](files/bins/A0%20-%2035.25mm%20-%203x3.3mf) · [3×4](files/bins/A0%20-%2035.25mm%20-%203x4.3mf) · [4×1](files/bins/A0%20-%2035.25mm%20-%204x1.3mf) · [4×2](files/bins/A0%20-%2035.25mm%20-%204x2.3mf) · [4×3](files/bins/A0%20-%2035.25mm%20-%204x3.3mf) · [4×4](files/bins/A0%20-%2035.25mm%20-%204x4.3mf) | Cura project | 2022 | 35.25 mm bins |
| B0_C0: [1×1](files/bins/B0_C0%20-%2047.75mm%20-%201x1.3mf) · [1×2](files/bins/B0_C0%20-%2047.75mm%20-%201x2.3mf) · [1×3](files/bins/B0_C0%20-%2047.75mm%20-%201x3.3mf) · [1×4](files/bins/B0_C0%20-%2047.75mm%20-%201x4.3mf) · [2×1](files/bins/B0_C0%20-%2047.75mm%20-%202x1.3mf) · [2×2](files/bins/B0_C0%20-%2047.75mm%20-%202x2.3mf) · [2×3](files/bins/B0_C0%20-%2047.75mm%20-%202x3.3mf) · [2×4](files/bins/B0_C0%20-%2047.75mm%20-%202x4.3mf) · [3×1](files/bins/B0_C0%20-%2047.75mm%20-%203x1.3mf) · [3×2](files/bins/B0_C0%20-%2047.75mm%20-%203x2.3mf) · [3×3](files/bins/B0_C0%20-%2047.75mm%20-%203x3.3mf) · [3×4](files/bins/B0_C0%20-%2047.75mm%20-%203x4.3mf) · [4×1](files/bins/B0_C0%20-%2047.75mm%20-%204x1.3mf) · [4×2](files/bins/B0_C0%20-%2047.75mm%20-%204x2.3mf) · [4×3](files/bins/B0_C0%20-%2047.75mm%20-%204x3.3mf) · [4×4](files/bins/B0_C0%20-%2047.75mm%20-%204x4.3mf) | Cura project | 2022 | 47.75 mm bins |
| A1: [1×1](files/bins/A1%20-%2065mm%20-%201x1.3mf) · [1×2](files/bins/A1%20-%2065mm%20-%201x2.3mf) · [1×3](files/bins/A1%20-%2065mm%20-%201x3.3mf) · [1×4](files/bins/A1%20-%2065mm%20-%201x4.3mf) · [2×1](files/bins/A1%20-%2065mm%20-%202x1.3mf) · [2×2](files/bins/A1%20-%2065mm%20-%202x2.3mf) · [2×3](files/bins/A1%20-%2065mm%20-%202x3.3mf) · [2×4](files/bins/A1%20-%2065mm%20-%202x4.3mf) · [3×1](files/bins/A1%20-%2065mm%20-%203x1.3mf) · [3×2](files/bins/A1%20-%2065mm%20-%203x2.3mf) · [3×3](files/bins/A1%20-%2065mm%20-%203x3.3mf) · [3×4](files/bins/A1%20-%2065mm%20-%203x4.3mf) · [4×1](files/bins/A1%20-%2065mm%20-%204x1.3mf) · [4×2](files/bins/A1%20-%2065mm%20-%204x2.3mf) · [4×3](files/bins/A1%20-%2065mm%20-%204x3.3mf) · [4×4](files/bins/A1%20-%2065mm%20-%204x4.3mf) | Cura project | 2022 | 65 mm bins |
| B1: [1×1](files/bins/B1%20-%2090mm%20-%201x1.3mf) · [1×2](files/bins/B1%20-%2090mm%20-%201x2.3mf) · [1×3](files/bins/B1%20-%2090mm%20-%201x3.3mf) · [1×4](files/bins/B1%20-%2090mm%20-%201x4.3mf) · [2×1](files/bins/B1%20-%2090mm%20-%202x1.3mf) · [2×2](files/bins/B1%20-%2090mm%20-%202x2.3mf) · [2×3](files/bins/B1%20-%2090mm%20-%202x3.3mf) · [2×4](files/bins/B1%20-%2090mm%20-%202x4.3mf) · [3×1](files/bins/B1%20-%2090mm%20-%203x1.3mf) · [3×2](files/bins/B1%20-%2090mm%20-%203x2.3mf) · [3×3](files/bins/B1%20-%2090mm%20-%203x3.3mf) · [3×4](files/bins/B1%20-%2090mm%20-%203x4.3mf) · [4×1](files/bins/B1%20-%2090mm%20-%204x1.3mf) · [4×2](files/bins/B1%20-%2090mm%20-%204x2.3mf) · [4×3](files/bins/B1%20-%2090mm%20-%204x3.3mf) · [4×4](files/bins/B1%20-%2090mm%20-%204x4.3mf) | Cura project | 2022 | 90 mm bins |
| C1: [1×1](files/bins/C1%20-%2092.75mm%20-%201x1.3mf) | Cura project | 2022 | 92.75 mm bin |
| C2: [1×1](files/bins/C2%20-%20125mm%20-%201x1.3mf) | Cura project | 2022 | 125 mm bin |

The 90 mm 4×1 bin has tree supports turned on in its saved project. None of the other bins do, so check the preview before you print it.

I also posted these on [Printables](https://www.printables.com/model/183379-parametric-grid-and-bin-storage), and on Thangs as the [grid](https://thangs.com/designer/sjcundy/3d-model/Parametric%20Grid%20System-61447) and the [bins](https://thangs.com/designer/sjcundy/3d-model/Parametric%20Bins%20-%20Various%20Heights%20and%20Sizes-64592). The write-up, photos and files are mine and licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/).

## Not recorded

- The measured size of the drawer, a printed grid or a stack of bins.
- How much glue I used, or how long it took to set.
