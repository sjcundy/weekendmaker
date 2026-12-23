# Fusion sizes for 3D printed parts: walls, screws and inserts

This is how I set up a printed part in Fusion so I can change it after a test print, and what I check before I export it. The tables have the sizes I start from.

**Checked** means I have confirmed it on my own parts or from the maker's drawing. **Starting value** means it's a common value that I haven't tested on its own. They are for a Bambu Lab X1 Carbon with a 0.4 mm nozzle.

## Set up the model

1. **Measure first.** Write down which sizes you measured and which came from a drawing or datasheet.
2. **Name the sizes that matter.** Use a user parameter for each one and a formula where one depends on another. For a tool pocket, keep the caliper reading and the clearance as separate parameters. Then a wrong reading is one change.
3. **One component for each printed part,** all in one design, so you can see them together.
4. **Model each part the way it will print.** Then use joints or copies to show it assembled.
5. **Put the clearance in the model.** I leave the slicer's X-Y hole compensation at 0, so the file gives the same part to anyone who prints it. The values are in [test-fitting a printed part](test-fitting-printed-parts.md).

## Walls and small features

| What | Size | Status |
| --- | ---: | --- |
| Normal wall | 1.6 mm | Checked |
| Wall that carries load | 2.4 mm | Checked |
| Thinnest wall | 0.84 mm, two lines | Starting value |
| Raised or sunk detail | 0.6 mm | Starting value |
| Smallest text | 4 mm high | Starting value |
| Smallest vertical hole | 1.5 mm | Starting value |
| Chamfer on edges touching the bed | 0.4 mm | Starting value |
| Steepest overhang with no support | 45° | Starting value |
| Longest bridge | About 15 mm | Starting value |
| Largest part on a 256 mm bed | 250 mm, with a 3 mm margin on each side | Starting value |

My tool holder is 241.4 mm wide and fits on that bed.

## Screws and inserts

| Hardware | Hole | Status |
| --- | --- | --- |
| M3 heat-set insert, 4 mm long, 5 mm outside | 4.35 mm across, at least 5 mm deep, with 1.6 mm of wall around it | Checked against the seller's drawing. Used in the [lightbox](https://github.com/sjcundy/weekendmaker/blob/main/projects/modular-lightbox/README.md). |
| M3 countersunk screw from Bambu Lab | 7.1 mm across the top, 75° | Checked. They sat proud in a 90° countersink. |

Holes for a screw to pass through, or to cut its own thread in plastic. These are starting values.

| Screw | Pass through | Cut its own thread |
| --- | ---: | ---: |
| M2 | 2.4 mm | 1.7 mm |
| M2.5 | 2.9 mm | 2.2 mm |
| M3 | 3.4 mm | 2.6 mm |
| M4 | 4.5 mm | 3.5 mm |
| M5 | 5.5 mm | 4.4 mm |

Inserts vary between sellers. Measure yours and check the listing before you use 4.35 mm.

## Material

| Material | Softens at about | Notes |
| --- | ---: | --- |
| PLA | 55 °C | Don't use it in a parked car |
| PETG | 70 °C | Between PLA and ASA |
| ASA | 95 °C | *Reference:* a common choice for car interiors and sun |
| PAHT-CF | See the maker's datasheet | What I used for my MR2 sun visor mount. It has carbon fibre in it, so it needs a hardened nozzle. |

The temperatures are general datasheet values and I haven't tested them.

## Design for printing

- **Pick the direction first.** Parts are weakest between layers, so run the layers along the load.
- **Give a sideways hole a pointed or flat top.** A round one sags.
- **Split a part that needs a lot of support.** Keep the joint away from the loaded area and add a pin or key so the halves line up.
- **Add a lead-in.** My tool pockets have a 0.6 mm chamfer at the top.
- **Leave room for fingers.** My inserts have a half-round notch on two sides so they lift out.
- **Check thin walls between pockets.** I use at least 1.2 mm.

## Check before you export

1. Look at the parts from the top, front and side, and at an angle.
2. Run the interference check on the assembly. Parts that touch by design still need their clearance.
3. **Look at every outside face for holes.** One of my tool holder drawers had a thin lip that left an opening in the side.
4. Check that parts can come out as well as go in.
5. Measure one known size in the exported file.
6. Export one 3MF for each part, with the version in the name.
7. Write down the version, which way up it prints, the material and the settings.
8. [Print a test piece](test-fitting-printed-parts.md) for any fit you aren't sure of.

An exported 3MF from Fusion has the shape only. If you share it, include the print settings with it.

## Examples

- [Electronics tool holder](../projects/tool-holder/README.md): clearances, magnets and lift-out inserts, with the Fusion file.
- [MR2 battery tie-down](https://github.com/sjcundy/weekendmaker/blob/main/projects/mr2-tie-down/README.md) and [sun visor bracket](https://github.com/sjcundy/weekendmaker/blob/main/projects/mr2-visor/README.md): printed parts for the car.
