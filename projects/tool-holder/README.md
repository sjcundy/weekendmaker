# 3D printed holder for electronics hand tools, with a drawer

I built this holder for the small tools on my electronics bench: picks, tweezers, brushes, a grinder, a solder sucker and about 20 others. The tools stand in a cradle tilted back at 45°, in four inserts that lift out. If I change a tool, I reprint one insert and not the whole holder. There is a tray along the front and a drawer underneath.

I started on November 21, 2026 and it was finished and in use on December 4. I sized the pockets by printing the inserts and trying the real tools in them.

![Front view of the white holder on a bench mat, filled with tools, with a honeycomb pattern on its two front edges.](media/loaded-front.webp)

*December 21, 2026. The finished holder with its tools.*

## Applies to

- **My tools:** the pockets fit the exact tools in the [pocket table](#pocket-sizes). Measure yours before printing an insert.
- **Printer:** the base is 241.4 mm wide, so it needs a 256 mm bed. I used a Bambu Lab X1 Carbon.
- **Height:** I designed it to go under a shelf 175 mm above the bench. See [tool length](#tool-length-under-a-shelf).

It replaced an organiser where everything leaned on everything else.

![Orange desk organiser with brushes, tweezers, knives and picks leaning in different directions.](media/before-organiser.webp)

*November 15, 2026. What I was using before.*

## Sizes

These are design dimensions from the files.

| Part | Size |
| --- | --- |
| Base | 241.4 wide × 126.3 deep × 128.9 mm high, plus 1 mm for the feet |
| Cradle, inside | 235 × 94.9 × 74.1 mm, which is five units of 47 mm |
| Cradle walls and base plate | 3.2 mm and 3 mm |
| Inserts A, B and D (one unit) | 46.4 × 94.3 × 74.1 mm |
| Insert C (two units) | 93.4 × 94.3 × 74.1 mm |
| Gap between insert and cradle | 0.3 mm on each side |
| Insert floor, and least wall between pockets | 3 mm and 1.2 mm |
| Cups | 30 mm inside, 33.2 mm outside, 55 mm high, in a 33.8 mm socket |
| Full drawer | 241.4 × 64.5 × 64.5 mm, with 1.6 mm walls and a 12 mm front lip |
| Half drawers | 120.2 mm long each, same section |
| Gap around the drawer | 0.5 mm |
| Feet | 12.0 mm across × 2.5 mm, in recesses 12 mm across × 1.5 mm deep |

![CAD side view with the honeycomb cradle at 45 degrees, a triangular drawer end with a logo below it, and a low tray in front.](media/side-cad.webp)

*Side view from the CAD model. The drawer uses the triangle under the cradle.*

## Parts, materials and tools

| Item | Details | Status |
| --- | --- | --- |
| PLA, white and black | White for the base, drawer and cups. Black for the inserts. Brand not recorded. | Used |
| TPU 95A, white | Four feet | Used |
| [Bambu Lab CA001 magnets](https://bambu-lab-ca.myshopify.com/products/round-magnet) | 4 mm across × 2 mm. Bought June 20, 2024, 20 in a pack. | I believe these are the ones fitted |
| Bambu Lab X1 Carbon | 0.4 mm nozzle | Used |
| Calipers | For every tool | Used |

The full drawer needs two magnets, one in the drawer and one in the middle of the base. Two half drawers need four.

## Print settings

These are from my print notes.

| Setting | Value |
| --- | --- |
| Material and layer height | PLA, standard 0.2 mm profile |
| Infill | 15% |
| Supports and brim | None |
| Plate | Textured PEI |
| X-Y hole compensation | 0. The allowance is already in the model. |
| Wall loops | 4 |
| Base | Floor down |
| Inserts and cups | Open side up |
| Drawers | Standing on the end with the logo. The full drawer is 241.4 mm tall this way. |
| Feet | TPU, fed directly and not through the AMS |

## Steps

### 1. Measure the tools

I laid out the tools in groups on a cutting mat, gave each one a number, and measured it with calipers. Measure the widest point that has to go into the pocket. That isn't always at the end: my tweezers are thickest in the middle.

![Flux syringe, card, grinder, solder sucker, magnetic tray, scissors, folding knife, paste tube, stone and cotton swabs laid out on a cutting mat.](media/tools-laid-out.webp)

*November 21, 2026. One of the four groups.*

### 2. Print a small strip first

My first test was a strip of holes and slots 15 mm deep. It showed me two things:

- **Holes print small.** A 22 mm hole measured 21.8 mm and a 12 × 10 mm slot measured 11.8 × 9.8 mm.
- **15 mm is too shallow to judge a fit.** The tweezers never reached their thick part and long tools leaned over.

### 3. Size the pockets

The rule that worked was **caliper reading + 0.2 mm in total**. That covers most of the tools. A few needed more:

| Tool | Extra | Why |
| --- | --- | --- |
| Flux brushes | 0.5 mm | The metal handle is hollow and squashed out of round |
| iFixit opening tool | 0.7 mm | I had to push hard to get it in at 0.2 |
| MECHANIC SW-5S needle | 0.7 mm | It went in at 0.2 but was too snug. I printed insert C again with the larger pocket. |

Pockets are 71.1 mm deep. A short tool would disappear in that, so its pocket is shallower and leaves about 45 mm to hold.

### 4. Print the inserts and try every tool

I printed the inserts at full depth and tried each tool in its own pocket. In the first set of A to C, 12 groups of pockets were right, 8 were tight and none were loose. Most of the tight ones came from a low caliper reading and not from the 0.2 mm. I measured those tools again and reprinted.

The brass folding knife still wouldn't go in after that, but it did fit the pocket for the ceramic scissors. I gave it the same 24.2 × 7.2 mm pocket and it fits.

### 5. Try the order

I moved some tools and swapped the inserts around before settling. From the front, left to right, it is **C, B, A, D**. The syringe lever has room to swing on the left end, and the two foam swab pockets got 4 mm more space between them.

### 6. Test the magnet pockets

The first pockets were 4.30 mm and the magnets were loose. I printed a coupon with five sizes, in both directions: facing up like the base, and facing sideways like the drawer.

| Pocket | Result |
| --- | --- |
| 4.30 mm | Loose in the first base and drawers |
| **4.15 mm** | **Fits in both directions. This is what I used.** |
| 4.10 mm | Would need tapping in |

All the pockets are 2.20 mm deep for a 2 mm magnet.

### 7. Print the rest and put it together

1. Print the base, one set of drawers, two cups and four feet.
2. Press a foot into each of the four recesses under the base.
3. Check which way round the magnets attract before you press them in. Hold one against the other and mark the faces.
4. Press the magnets into the base and the drawer. They should sit just below the surface.
5. Slide the drawer in from the side and check that it closes and stays closed.
6. Drop the inserts into the cradle in order, then put the cups in insert D.

![Side of the empty drawer tunnel with three small round magnet pockets in the floor, below the honeycomb wall.](media/tunnel-magnets.webp)

*The three pockets in the floor of the drawer tunnel. The middle one is for the full drawer and the outer two are for the half drawers.*

Each insert has a half-round notch on both sides near the back, so you can lift out a middle one with two fingers.

## Pocket sizes

![Numbered plan of the four inserts, with C on the left, then B, A and D.](media/pocket-map.webp)

*I drew this from the final print files. The front of the holder is at the bottom.*

Sizes are in millimetres, left to right first, then front to back. Pockets are 71.1 mm deep unless a depth is given.

| # | Tool | Reading | Pocket |
| ---: | --- | --- | --- |
| 1 | 2UUL DA85 grinder | 22 | 22.2 round |
| 2 | Foam swab stick (two pockets) | 9 × 16.5 handle | 9.2 × 16.7 |
| 3 | Paste spreader in an orange Fiskars handle | 12 | 12.2 round |
| 4 | MECHANIC SW-5S needle | 8 | 8.7 round |
| 5 | Paste spreader in a silver handle | 8 | 8.2 round |
| 6 | RELIFE RL-062D booster, syringe down | 19 | 19.2 round |
| 7 | Engineer SS-02 solder sucker, nozzle down | 20 | 20.2 round |
| 8 | Fibreglass brush pen, back end down | 11.3 | 11.5 round |
| 9 | Flux brush, bristles up (two pockets) | 6.7 | 7.2 round |
| 10 | iFixit card, on edge | Not measured | 56.8 × 2.8, 40 deep |
| 11 | RELIFE TK1 scraper | 12 × 6 | 12.2 × 6.2 |
| 12 | Two flat scrapers, together | Not measured | 11.8 × 3.8 |
| 13 | MECHANIC MS7 magnetic tray, on edge | 60 × 5.7 | 60.2 × 5.9, 60 deep |
| 14 | Brass probe tip, with its cover | 5.2 | 5.4 round, 45 deep |
| 15 | Tweezers (five pockets) | 9 × 10.5 | 9.2 × 10.7 |
| 16 | Brass folding knife | 20.7 × 8 | 24.2 × 7.2 |
| 17 | Tweezer sharpening stone | Not measured | 36.8 × 9.8, 55 deep |
| 18 | iFixit Jimmy, handle down | Not measured | 29.8 × 9.8 |
| 19 | MaAnt ceramic scissors | 24 × 7 | 24.2 × 7.2, 65 deep |
| 20 | Spatula (three pockets) | At least 5.8 thick | 11.8 × 6.0 |
| 21 | Pick or hook (six pockets) | 8.5 at the hook | 8.7 round |
| 22 | Nylon spudger (two pockets) | 8.3 × 5.4 for the wider one | 8.5 × 5.6 |
| 23 | iFixit plastic opening tool | 10.5 × 7.5 | 11.2 × 8.2, 40 deep |
| 24 | Spare | | 26.6 × 21.7 and 20 × 14, both 65 deep |
| 25 | Cup for micro brushes, paddle brushes and a paste tube | | 33.8 round, 30 deep |
| 26 | Cup for cotton swabs | | 33.8 round, 30 deep |
| 27 | 2UUL grinder bit box | 13 × 13 | 13.2 × 13.2, 25 deep |

The two cups are the same, so they can swap places. Where a tool has no reading, I used the slot that fitted on the test strip and took off the 0.2 mm that the strip had printed small.

## Tool length under a shelf

Because of the tilt, a tool in the back row reaches higher than the same tool in the front row. Under my 175 mm shelf, with 10 mm to spare, the longest tool works out to about:

- **208 mm** in the lowest row, at the front
- **138 mm** in the highest row, at the back

My longest tool is the foam swab stick at 190 mm, so it is in the front row.

## Where the records disagree

| Question | What each source says | What I would go by |
| --- | --- | --- |
| Solder sucker size | My design spec says 21.5 mm. My caliper reading is 20 mm. | 20 mm. The 20.2 mm pocket fits. |
| Magnet thickness | One early note says 3 mm. The order and the model say 2 mm. | 2 mm. No order shows a 4 × 3 mm magnet. |

## What I would change

- **Two-colour logo.** The logo on the drawer ends is set flush in a second colour. It is readable, but printing it was a problem. I would try a raised logo in one colour.
- **Feet.** The first feet were 11.8 mm in a 12 mm recess and were a bit loose. At 12.0 mm they fit much better.
- **Drawer front.** The first drawers had no lip, so things would roll out. My next design had a thin lip, but it left a hole in the side of the holder in CAD, so I didn't use it. The final one has a solid 12 mm wedge.
- **Magnets.** The hold is light. It's enough for this drawer, but I would test it again for anything heavier.

## How it is holding up

On December 4 the magnets fitted the reprinted base and held the drawer. The base sits flat and the tools fit. By December 21 I had it on the top level of my bench rack, where height isn't a limit.

![The loaded holder on the top tray of a white bench rack, above a power supply and hot-air station.](media/on-the-rack.webp)

*December 21, 2026. Where it is now.*

![Loaded holder seen from its left side, with the drawer pulled out behind it and a cable inside.](media/loaded-side.webp)

*The full drawer slides out of the side.*

![Loaded holder from above, showing the black inserts, the front tray and the two cups.](media/loaded-open-drawer.webp)

*From above, with insert C on the left and the cups on the right.*

More of the tools I measured:

![Opening tool, spudgers, iFixit Jimmy, picks and spatulas lined up on a cutting mat.](media/picks-and-opening-tools.webp)

*Picks, spatulas and opening tools.*

![Tweezers, scrapers, knife handles and brushes lined up on a cutting mat.](media/tweezers-and-blades.webp)

*Tweezers, scrapers, spreaders and brushes.*

![Seven micro brushes, two paddle brushes, a brass probe tip and a needle tool on a cutting mat.](media/brushes-and-round-tools.webp)

*Small brushes, the probe tip and the SW-5S needle.*

## Credit

The angled cradle with drop-in inserts comes from K2_Kevin's [Rugged Modular Maker Station](https://makerworld.com/en/models/2598317-rugged-modular-maker-station-gridfinity) on MakerWorld. I measured that design for the layout, and mine is a new model without its Gridfinity base. Its licence only allows work based on it to be shared on MakerWorld, with credit and not for sale.

I made the CAD model with AI help. I measured the tools, chose the layout and tested the prints. Claude and Codex built and changed most of the Fusion model from that.

## Files

The model files aren't here, because of the licence above.

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| Tool holder model and print files | Fusion, STEP and 3MF | v4, December 3, 2026 | Left out: third-party licence terms. Work based on [K2_Kevin's design](https://makerworld.com/en/models/2598317-rugged-modular-maker-station-gridfinity) can only be shared on MakerWorld |
| Rugged Modular Maker Station models | STL and 3MF | | Left out: third party, [on MakerWorld](https://makerworld.com/en/models/2598317-rugged-modular-maker-station-gridfinity). The design that gave me the layout |

If you draw your own, you need one base, one each of inserts A to D, two cups and four feet, plus the full drawer or the two half drawers. The sizes and pocket table on this page cover the parts that matter for fit.

[Test-fitting a printed part](../../bench/test-fitting-printed-parts.md) and [modelling and print checks](../../bench/modelling-design-and-print-checks.md) cover the same method for other parts.

## Not recorded

- Print time and filament weight.
- Whether the drawer in the photos has 4.15 mm or 4.30 mm magnet pockets. Only the base is recorded as reprinted.
