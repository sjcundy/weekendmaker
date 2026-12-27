# 3D print clearances and test-fitting a printed part

Use this when a printed part has to fit a tool, a magnet, a screw or another part. Print a small test piece first and change the model before you print the whole thing. The tables have the clearances I use and how sure I am of each one.

## The short version

- **A tool in a pocket:** measure the tool and add 0.2 mm in total. A 12.0 mm handle gets a 12.2 mm pocket.
- **A printed insert in a printed tray:** leave 0.3 mm on each side.
- **A 4 × 2 mm magnet:** make the pocket 4.15 mm across and 2.20 mm deep.
- **Anything else:** start from the second table and print a test.

These are for PLA with a 0.4 mm nozzle on my Bambu Lab X1 Carbon, with the slicer's X-Y hole compensation at 0. Another printer or material can be different.

## Clearances that worked on my parts

| Fit | Clearance | Where it worked |
| --- | --- | --- |
| Tool in a pocket | 0.2 mm in total (0.1 on each side) | Most of the pockets in my [electronics tool holder](../projects/tool-holder/README.md), and earlier tool holders |
| Hollow or squashed handle | 0.5 mm in total | Flux brushes |
| Needle tool that was too snug at 0.2 | 0.7 mm in total | Same holder, on the reprinted insert |
| Printed insert that lifts out of a tray | 0.3 mm on each side | Tool holder inserts, 46.4 mm wide in a 47 mm space |
| Drawer in a printed base | 0.5 mm gap | Tool holder drawer |
| Magnet, 4 × 2 mm | 4.15 mm pocket, 2.20 mm deep | Facing up and facing sideways |
| 3 mm steel pin, hole printed on its side | 3.3 mm hole to grip, 3.7 mm hole to turn | Hinges on my [walkie-talkie box](../projects/walkie-talkie-box/README.md). Its latch turns in a 3.5 mm hole |
| TPU foot in a PLA recess | Same size as the recess, 12.0 mm | 11.8 mm was a bit loose |

Holes print small on my printer. A 22 mm hole measured 21.8 mm and a 12 × 10 mm slot measured 11.8 × 9.8 mm. That is why a tool needs 0.2 mm just to go in.

That is one test strip, so treat it as a guide. Don't add it twice. If a size already worked in a test print, use that size as it is.

## Starting values I haven't tested

These are common values for this kind of printer. They are per side, so double them for a hole.

| Fit | Per side | Use it for |
| --- | ---: | --- |
| Press | 0.05 mm | Pins that shouldn't fall out |
| Snug | 0.10 mm | Push in by hand and stay put. This one is checked, on several of my organisers. |
| Slip | 0.15 mm | Slides together without force |
| Lid | 0.20 mm | Lids and sliding covers |
| Free | 0.25 mm | Turns or slides freely |
| Print in place | 0.35 mm | Moving parts printed together |
| Hole printed on its side | Add 0.10 mm | The top of the hole sags |
| Stacked faces | 0.20 mm | The gap between one face and the one above |

## Steps

### 1. Measure the real part

1. Measure in several places, and at the widest point that goes in. My tweezers are thickest in the middle and not at the end.
2. Measure twice and write it down. In my first tool inserts, most of the tight pockets came from a low reading and not from the clearance.
3. Note the depth, the edge radius and the room your fingers need to get it out.

### 2. Print a small test

1. Put several sizes on one piece and mark each one. For the magnets I used 4.30 to 4.10 mm in steps of 0.05 mm.
2. Use the same material, nozzle and layer height as the real part.
3. **Print it the same way up.** A hole on its side is a different shape from one facing up. My magnet test has both.
4. Make it deep enough. My first strip was 15 mm deep and long tools just leaned over in it. For tools, print one insert at full depth.

### 3. Try each one

1. Push the part in by hand. It should start straight and go all the way down.
2. Take it out again. If you need pliers, it's too tight.
3. Stop if it binds. Don't force an original part.
4. Write down the size and one word: loose, good or tight.

### 4. Fix the model and print one

| Result | What to do |
| --- | --- |
| Tight, and the reading was low | Measure again and change the reading, not the clearance |
| Tight, and the reading was right | Add 0.1 to 0.3 mm to that pocket only |
| Loose | Take off 0.05 to 0.1 mm |
| Good on the test piece but tight in the real part | Check for a bulge at the first layer, then the print orientation |

Print one full part and try it before you print the rest.

## Check the direction of the load

A printed part is weakest between its layers. If a post or hook carries a load, print it so the layers run along it and not across it. For the [MR2 sun visor bracket](https://github.com/sjcundy/weekendmaker/blob/main/projects/mr2-visor/README.md), the original designer says to print it standing up with supports for this reason.

A fit test won't show this. Pull on a spare part by hand, in the direction of the real load, before you trust it.

## What to write down

Tool or part, reading, pocket size, result, file version, material and which way up it was printed. The [tool holder](../projects/tool-holder/README.md#pocket-sizes) has an example with 27 entries.

More on this: [Prusa on modelling with printing in mind](https://help.prusa3d.com/article/modeling-with-3d-printing-in-mind_164135). My sizes for walls, screws and inserts are in [modelling and print checks](modelling-design-and-print-checks.md).
