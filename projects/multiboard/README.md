# Multiboard holders in Fusion: box, cylinder and Gridfinity shelf

I made a box, a cylinder and a shelf for Gridfinity bins that all share one Multiboard mounting plate. I wanted to use two holes and keep the bolt heads flush. I designed them in Fusion in September 2024 with the sizes as parameters, so a new holder starts with the size of the tool.

![Blue printed holders on a honeycomb board, holding a scraper, a folding knife, snips, a tape measure and a glue stick.](media/figure-02.webp)

*September 2024. The first printed holders in use.*

## Applies to

- **Board:** Multiboard with 25 mm hole spacing. Each holder uses two holes side by side.
- **Bolts:** two small 13 mm flat-head Multiboard T-bolts per holder. They aren't my design, so get them from Multiboard.
- **Bins:** the shelf takes standard 42 mm Gridfinity bins.
- **Printer:** I designed for a 0.4 mm nozzle. I have no test record for other sizes.

## Pick a ready-made size

Outside sizes are read from the print files and include the mounting plate.

| Holder | Width × depth × height |
| --- | --- |
| Fastback knife box | 50 × 23.3 × 61.2 mm |
| Snips box | 50 × 20.1 × 65.2 mm |
| Scraper box | 50 × 13.3 × 85.2 mm |
| Measuring tape clip | 50 × 12.8 × 39.2 mm |
| 25 mm cylinder | 45.2 × 33.8 × 64.2 mm |
| 50 mm cylinder | 54 × 58.8 × 64.2 mm |
| 75 mm cylinder | 79 × 83.8 × 64.2 mm |
| 100 mm cylinder | 104 × 108.8 × 64.2 mm |
| Shelf, 1 to 4 bins wide | 46, 88, 130 or 172 mm wide. 49.8 mm deep for one bin or 91.8 mm for two. 50.2 mm high |

Each cylinder is 42 mm tall inside the design and comes with a closed or an open bottom.

![Rendered Gridfinity shelves sized for several bin footprints.](media/gridfinity-shelf-sizes.webp)

*The shelf sizes, from the September 2024 design.*

## Make your own size

![Orange CAD render of a box, cylinder and Gridfinity shelf with honeycomb walls.](media/figure-01.webp)

*The three parts, from the September 2024 design.*

These are the parameters in version 18 of the design. I haven't printed from version 18, so test one holder first. The photos and the print files are from September 2024.

| Parameter | Value | What it does |
| --- | --- | --- |
| `box_width`, `box_height`, `box_depth` | 50 mm each | Inside size of the box. My recommended minimums are 46, 5 and 2 mm |
| `box_bottomless` | 0 | 1 leaves the bottom open |
| `cylinder_diameter`, `cylinder_height` | 31.2 mm, 42 mm | Inside size of the cylinder |
| `cylinder_bottomless` | 0 | 1 leaves the bottom open |
| `gridfinity_num_u_base_width`, `gridfinity_num_u_base_depth` | 1, 1 | Shelf size in 42 mm bins |
| `gridfinity_num_u_base_height` | 3 | Shelf height in 7 mm steps |
| `wall_thickness` | 2 mm | Walls. The honeycomb pattern scales with it |
| `multiboard_spacing` | 25 mm | Hole spacing on the board |
| `bolt_small_shaft_diameter`, `bolt_small_head_diameter` | 7.25 mm, 16.2 mm | Hole and recess for the T-bolt |
| `bolt_head_thickness` | 3.8 mm | Depth that keeps the bolt head flush |

The file also keeps the sizes I worked out for my own tools. I made each holder about a third of the tool's length and added 0.5 mm to the depth or diameter.

| Tool | Saved size before clearance | Holder height |
| --- | --- | --- |
| Snips | 40 mm wide, 11.8 mm deep | 126.5 mm ÷ 3, rounded up to 43 mm |
| Fastback knife | 30.5 mm wide, 15 mm deep | 117 mm ÷ 3 = 39 mm |
| Scraper | 38 mm wide, 5 mm deep | 189 mm ÷ 3 = 63 mm |
| Tape measure clip | 46 mm wide, 5 mm deep, no clearance added | 50 mm ÷ 3, rounded up to 17 mm |
| Bambu glue stick | 26 mm diameter | 99.5 mm ÷ 3, rounded up to 34 mm |
| Elmer's 8 g glue stick | 20 mm diameter | 81 mm ÷ 3 = 27 mm |
| Blukar flashlight | 26.2 mm diameter, no clearance added | 112.5 mm ÷ 3, rounded up to 38 mm |
| Deburring tool | 13.4 mm diameter | 148.1 mm ÷ 3, rounded up to 50 mm |

A tool narrower than 46 mm still needs a box at least 46 mm wide, because the two bolts set the width of the plate.

![Gold honeycomb board clipped to a black cart, with hand tools and glue sticks in blue holders and a white spray bottle.](media/whole-board.webp)

*September 2024. The whole board on my cart. The Elmer's glue stick is at the left, the Bambu one at the bottom right, and the deburring tool at the bottom left.*

## Print and fit one

1. Measure the tool's width and depth, or its diameter, and its length.
2. Pick a ready-made file, or set the parameters in Fusion and export the part you need.
3. Slice it. My saved Bambu Studio projects use these settings.

   | Saved setting | Value |
   | --- | --- |
   | Printer | Bambu Lab X1 Carbon, 0.4 mm nozzle |
   | Profile | 0.20 mm Standard |
   | Walls | 2 |
   | Top and bottom | 5 and 3 layers |
   | Infill | 15% grid |
   | Supports | Off |
   | Filament | PETG Basic at 255 °C |
   | Plate | Textured PEI |

4. Print one and check that both bolts line up with the board and sit flush in their recesses.
5. Try it with the tool in it before you print more. I haven't done a load test, so I don't have a weight limit for these.

![Empty blue holders bolted to a gold board, with the flush T-bolt heads showing above each one.](media/printed-holders-empty.webp)

*September 2024. The same holders empty. Two T-bolts hold each one, with the heads flush.*

## What I fixed along the way

- One early version failed when the box depth changed.
- The cylinder became fully parametric, and then I added the Gridfinity shelf.
- On September 17, 2024 I replaced a fixed number in the honeycomb with a formula, so the pattern resizes with the part.
- Version 18 rounds the number of honeycomb rows on the cylinder up. The September version, which the print files here came from, rounds down. I didn't write down why I changed it.

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Multiboard Accessories v18.f3d](files/Multiboard%20Accessories%20v18.f3d) | Fusion | v18, December 23, 2024 | Editable design with all the parameters above. I haven't printed anything from this version |
| [Multiboard Accessories - Box - Fastback.3mf](files/Multiboard%20Accessories%20-%20Box%20-%20Fastback.3mf) | 3MF model | September 17, 2024 | Folding utility knife |
| [Multiboard Accessories - Box - Measuring Tape Clip.3mf](files/Multiboard%20Accessories%20-%20Box%20-%20Measuring%20Tape%20Clip.3mf) | 3MF model | September 17, 2024 | Clip on the back of a tape measure |
| [Multiboard Accessories - Box - Scraper.3mf](files/Multiboard%20Accessories%20-%20Box%20-%20Scraper.3mf) | 3MF model | September 17, 2024 | Scraper |
| [Multiboard Accessories - Box - Snips.3mf](files/Multiboard%20Accessories%20-%20Box%20-%20Snips.3mf) | 3MF model | September 17, 2024 | Snips |
| [Multiboard Accessories - Cylinder - Bottom 25(d) x 42(h).3mf](files/Multiboard%20Accessories%20-%20Cylinder%20-%20Bottom%2025%28d%29%20x%2042%28h%29.3mf) | 3MF model | September 17, 2024 | 25 mm cylinder, closed bottom |
| [Multiboard Accessories - Cylinder - Bottom 50(d) x 42(h).3mf](files/Multiboard%20Accessories%20-%20Cylinder%20-%20Bottom%2050%28d%29%20x%2042%28h%29.3mf) | 3MF model | September 17, 2024 | 50 mm cylinder, closed bottom |
| [Multiboard Accessories - Cylinder - Bottom 75(d) x 42(h).3mf](files/Multiboard%20Accessories%20-%20Cylinder%20-%20Bottom%2075%28d%29%20x%2042%28h%29.3mf) | 3MF model | September 17, 2024 | 75 mm cylinder, closed bottom |
| [Multiboard Accessories - Cylinder - Bottom 100(d) x 42(h).3mf](files/Multiboard%20Accessories%20-%20Cylinder%20-%20Bottom%20100%28d%29%20x%2042%28h%29.3mf) | 3MF model | September 17, 2024 | 100 mm cylinder, closed bottom |
| [Multiboard Accessories - Cylinder - Bottomless 25(d) x 42(h).3mf](files/Multiboard%20Accessories%20-%20Cylinder%20-%20Bottomless%2025%28d%29%20x%2042%28h%29.3mf) | 3MF model | September 17, 2024 | 25 mm cylinder, open bottom |
| [Multiboard Accessories - Cylinder - Bottomless 50(d) x 42(h).3mf](files/Multiboard%20Accessories%20-%20Cylinder%20-%20Bottomless%2050%28d%29%20x%2042%28h%29.3mf) | 3MF model | September 17, 2024 | 50 mm cylinder, open bottom |
| [Multiboard Accessories - Cylinder - Bottomless 75(d) x 42(h).3mf](files/Multiboard%20Accessories%20-%20Cylinder%20-%20Bottomless%2075%28d%29%20x%2042%28h%29.3mf) | 3MF model | September 17, 2024 | 75 mm cylinder, open bottom |
| [Multiboard Accessories - Cylinder - Bottomless 100(d) x 42(h).3mf](files/Multiboard%20Accessories%20-%20Cylinder%20-%20Bottomless%20100%28d%29%20x%2042%28h%29.3mf) | 3MF model | September 17, 2024 | 100 mm cylinder, open bottom |
| [Multiboard Accessories - Gridfinity Shelf - 1u(w) x 1u(d) - 3u(h).3mf](files/Multiboard%20Accessories%20-%20Gridfinity%20Shelf%20-%201u%28w%29%20x%201u%28d%29%20-%203u%28h%29.3mf) | 3MF model | September 17, 2024 | Shelf 1 wide, 1 deep |
| [Multiboard Accessories - Gridfinity Shelf - 1u(w) x 2u(d) - 3u(h).3mf](files/Multiboard%20Accessories%20-%20Gridfinity%20Shelf%20-%201u%28w%29%20x%202u%28d%29%20-%203u%28h%29.3mf) | 3MF model | September 17, 2024 | Shelf 1 wide, 2 deep |
| [Multiboard Accessories - Gridfinity Shelf - 2u(w) x 1u(d) - 3u(h).3mf](files/Multiboard%20Accessories%20-%20Gridfinity%20Shelf%20-%202u%28w%29%20x%201u%28d%29%20-%203u%28h%29.3mf) | 3MF model | September 17, 2024 | Shelf 2 wide, 1 deep |
| [Multiboard Accessories - Gridfinity Shelf - 2u(w) x 2u(d) - 3u(h).3mf](files/Multiboard%20Accessories%20-%20Gridfinity%20Shelf%20-%202u%28w%29%20x%202u%28d%29%20-%203u%28h%29.3mf) | 3MF model | September 17, 2024 | Shelf 2 wide, 2 deep |
| [Multiboard Accessories - Gridfinity Shelf - 3u(w) x 1u(d) - 3u(h).3mf](files/Multiboard%20Accessories%20-%20Gridfinity%20Shelf%20-%203u%28w%29%20x%201u%28d%29%20-%203u%28h%29.3mf) | 3MF model | September 17, 2024 | Shelf 3 wide, 1 deep |
| [Multiboard Accessories - Gridfinity Shelf - 3u(w) x 2u(d) - 3u(h).3mf](files/Multiboard%20Accessories%20-%20Gridfinity%20Shelf%20-%203u%28w%29%20x%202u%28d%29%20-%203u%28h%29.3mf) | 3MF model | September 17, 2024 | Shelf 3 wide, 2 deep |
| [Multiboard Accessories - Gridfinity Shelf - 4u(w) x 1u(d) - 3u(h).3mf](files/Multiboard%20Accessories%20-%20Gridfinity%20Shelf%20-%204u%28w%29%20x%201u%28d%29%20-%203u%28h%29.3mf) | 3MF model | September 17, 2024 | Shelf 4 wide, 1 deep |
| [Multiboard Accessories - Gridfinity Shelf - 4u(w) x 2u(d) - 3u(h).3mf](files/Multiboard%20Accessories%20-%20Gridfinity%20Shelf%20-%204u%28w%29%20x%202u%28d%29%20-%203u%28h%29.3mf) | 3MF model | September 17, 2024 | Shelf 4 wide, 2 deep |
| Bambu Studio plates for the boxes, cylinders and shelves | Bambu project | September 17, 2024 | Left out: third party. They include a T-bolt from [Multiboard](https://www.multiboard.io/), which isn't my design. The settings are in the table above |
| 13 mm flat-head T-bolt | STL | Not recorded | Left out: third party. Get it from [Multiboard](https://www.multiboard.io/) |

I also posted these on [MakerWorld](https://makerworld.com/en/models/643847-multiboard-parametric-box-cylinder-gridfinity) and [Printables](https://www.printables.com/model/1007652-multiboard-parametric-box-cylinder-gridfinity-shel).

## Not recorded

- Which filament the blue holders in the photos were printed in.
