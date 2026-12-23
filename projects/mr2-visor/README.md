# 1991 MR2 sun visor bracket: 3D printed replacement

This is the oval bracket that holds the sun visor in my 1991 Toyota MR2. I started from [MR2 sun visor bracket](https://www.thingiverse.com/thing:4683461) by mavera, published on Thingiverse on December 12, 2020, and drew my own version in Fusion. I printed v5 in PAHT-CF, a carbon-fibre nylon, and it fits my car. mavera notes that the original Toyota brackets commonly crack.

**Use v5.** It was saved on June 18, 2026. The dimensions, the changes from mavera's part and a list of what to check before you print are below. I don't have a photo of it fitted.

![Fusion model of the oval visor mount showing two recessed screw holes and the rod socket in the middle.](media/visor-mount-v5.webp)

*The v5 model in Fusion, seen from the visible side. The post is behind it.*

## Applies to

- **My car:** 1991 MR2 Turbo (SW20 chassis).
- **Other years and trims:** mavera lists the original bracket for the SW20 in general. I have only fitted mine to my own car. Compare your old mount with the drawing first, starting with the screw spacing, the rod diameter and the lean of the post.
- **Left and right:** the part is the same from side to side, so one design should work for both. I didn't record which side I fitted.

![Back of a black oval visor mount on a one-inch grid, with a screw hole at each end and a round post in the middle.](media/original-mount-back.webp)

*September 12, 2025. The original mount from behind, on a one-inch grid. The post in the middle holds the visor rod.*

![Front of the same black oval mount, with a textured surface, two screw holes and the rod opening in the middle.](media/original-mount-front.webp)

*The same mount from the side you see in the car.*

## Dimensions

![Drawing of the visor mount with overall size, screw spacing, screw recess, post angle and socket diameters.](media/visor-mount-dimensions.webp)

*My drawing, made from the saved models.*

| Feature | v5 design dimension | What it has to match |
| --- | --- | --- |
| Overall size | 60.6 × 35.0 × 16.8 mm | Covers the opening in the headliner |
| Base thickness | 4.5 mm | Length of the screw |
| Screw centres | 39.5 mm apart | The two holes in the car |
| Screw hole | 8.1 mm | The original screw is 5.2 mm across the threads |
| Screw recess | 9.2 mm at the face, narrowing at a 35° included angle | The original screw head is 8.9 mm wide and 3.7 mm high |
| Post outside diameter | 13.2 mm | The opening behind the mount |
| Post angle | Leans 15° from square | The angle of the visor rod |
| Rod socket | 7.0 mm at the end of the post, opening to about 8.6 mm at the face | The visor rod. I didn't record its diameter or the clearance I ended up with. |
| Fillet where the post meets the base | 4.5 mm radius | Must clear the edge of the opening |

The base sketch in Fusion is 61.5 × 35.9 mm. Rounding the edges brings the finished part down to 60.6 × 35.0 mm.

**Check the screw head before you print.** My screw head is 8.9 mm and the hole behind the recess is 8.1 mm, so the head catches by only about 0.4 mm on each side. It fits my car, but a smaller head would pull through. If yours is under about 8.8 mm, change the hole size in Fusion or use a finishing washer. The Fusion file has a 6.2 mm screw size saved as `base_screw_od`, but the hole itself is set to 8.1 mm and doesn't use that value.

## What I changed

| Feature | mavera's original | My v2 | My v5, use this one |
| --- | ---: | ---: | ---: |
| Overall size, mm | 61.5 × 32.0 × 19.6 | 60.6 × 35.0 × 16.8 | 60.6 × 35.0 × 16.8 |
| Base thickness, mm | 4.5 | 4.5 | 4.5 |
| Screw centres, mm | 41.0 | 39.5 | 39.5 |
| Screw hole, mm | 6.1 | 8.1 | 8.1 |
| Screw recess at the face, mm | 10.0 | 9.2 | 9.2 |
| Post outside, mm | 15.0 | 13.2 | 13.2 |
| Socket at the end of the post, mm | 7.7 | 7.0 | 7.0 |
| Post lean | 20° | 15° | 15° |
| Fillet at the post, mm | Not measured | 2.25 | 4.5 |

I measured these from the model files and not from printed parts. The larger fillet is the only difference I found between v2 and v5 in the parts of the model I could compare. It adds material where the post joins the base, which is the place I would expect a visor mount to crack. My notes don't give the reason for each change.

## Parts, materials and tools

| Item | Details | Status |
| --- | --- | --- |
| Filament | PAHT-CF, a carbon-fibre filled high-temperature nylon | Used for v5 |
| Bambu PAHT-CF, black, 0.5 kg | Ordered August 28, 2024 | The only PAHT-CF I have an order for. I didn't note which spool I used. |
| Printer | Bambu Lab X1 Carbon, 0.4 mm nozzle | Saved in the v2 print file. Not recorded for v5. |
| Original screws | 5.2 mm thread, 12 threads per inch, 13 mm long, pointed tip, oval Phillips/JIS head | Measured. Reuse them if you have them. |
| Replacement screw | Toyota 90159-50311 | First choice in my notes, but I haven't tried one. No parts list I found gives an MR2 visor screw number. |

You also need a JIS or Phillips screwdriver that fits the head well, and calipers. My printer details are on the [3D printing tools page](../../tools/modelling-and-3d-printing.md).

PAHT-CF is abrasive and takes up moisture. *Reference:* use a hardened nozzle and dry the filament by the maker's instructions. A visor mount sits behind glass in the sun, so I wouldn't use PLA for the finished part. It softens at temperatures a parked car can reach.

## Print settings

There is no saved print file for v5, so I can't give the settings I used in PAHT-CF. This is what the v2 file from September 21, 2025 has saved.

| Setting | v2 saved setting |
| --- | --- |
| Material | Bambu PLA Basic, 220 °C nozzle, 55 °C textured plate |
| Layer height | 0.2 mm |
| Walls | 2 |
| Top and bottom layers | 5 and 3 |
| Infill | 15% grid |
| Supports | Off |
| Position | Visible face down on the plate, post pointing up |

Treat those as a cheap fit-test print and not as settings for the final part.

**Print the final part standing up.** mavera strongly recommends printing with the flat face perpendicular to the plate, with supports, and not face down. That way the layers run along the post and across the face, so the visor doesn't pull them apart. mavera used PETG at 100% infill with 0.16 mm layers. I saved a second v2 plate with the part standing on its edge with supports, but my notes don't say which position I used for v5.

For PAHT-CF, start from the slicer's profile for that filament and use the standing position with solid or near solid infill.

## Steps

1. **Measure your car first.** Take off the old mount and measure the screw spacing, the visor rod, the screw head and the opening. Compare them with the dimensions above. Work gently, since the headliner trim is old.
2. **Pick a file.** If my sizes match your car, use the v5 3MF or STL as it is and go to step 4. To change a size, open v5 in Fusion. The sizes are saved as user parameters under **Modify > Change Parameters**. The useful ones are `base_screw_inset` (11 mm from each end of the 61.5 mm sketch), `rod_post_id` (7 mm), `base_rod_angle` (75°) and `post_fillet`.
3. **If you changed it, export the body** as a 3MF or STL. Fusion's free personal version can do this.
4. **Print a test in PLA** with the visible face down, since it needs no supports that way. A test part is enough to check the holes, rod and angle. See [test fitting printed parts](../../bench/test-fitting-printed-parts.md).
5. **Check the socket.** The rod should slide in and turn without play. If it is tight, ream it a little at a time with the visor out of the car. Don't force it, because that splits the post along the layers.
6. **Check the screw heads.** Each one should sit in its recess and not pull through.
7. **Hold the test part in place.** Going by the model, the post goes into the roof with the recesses facing you. The base should sit flat with no gap, and the post should line up with the rod. If it leans the wrong way, turn the mount end for end.
8. **Print the final part in PAHT-CF,** standing up with supports, and repeat the checks. Nylon can shrink differently from PLA, so a hole that fits in one may not fit in the other.
9. **Fit it with the original screws.** Start both by hand, then tighten them evenly until the base is snug. The screws cut into the car's old holes and the heads press on plastic, so stop there. I have no torque value for them.
10. **Swing the visor through its full travel.** It should stay where you put it and not touch the mirror or trim.

## How I checked it and how it is holding up

I printed v5 in PAHT-CF and it fits. I didn't record measurements of the print, the date I fitted it, or how it holds up on hot days.

Look at it after the first few hot days and then once a season. Check for a crack where the post meets the base, a socket that has loosened, and screw heads that have sunk into the recess. Take it out if the visor starts to droop, since a loose visor can drop into your view while driving.

## Licence and credit

The original is **MR2 sun visor bracket** by mavera, [on Thingiverse](https://www.thingiverse.com/thing:4683461), under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). My versions change the outline, screw spacing, holes, post, socket, angle and fillet as listed above. They are shared under the same licence: credit both of us, no commercial use, and share changes the same way.

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [mr2-visor-v5.f3d](files/mr2-visor-v5.f3d) | Fusion | **v5, June 18, 2026. Use this one.** | The version I printed and fitted. Editable, with the user parameters. |
| [mr2-visor-mount-v5.3mf](files/mr2-visor-mount-v5.3mf) | 3MF, mm | v5, exported December 23, 2026 | The same v5 part, ready to slice. It has no print settings, and I haven't printed from this export. |
| [mr2-visor-mount-v5.stl](files/mr2-visor-mount-v5.stl) | STL, mm | v5, exported December 23, 2026 | The same part for slicers that don't open 3MF. |
| [mr2-visor-mount-v2.3mf](files/mr2-visor-mount-v2.3mf) | 3MF, Bambu Studio | v2, September 21, 2025. Superseded. | Print project with the PLA settings above. My account number is removed and nothing else is changed. |
| [mr2-visor-mount-v2.stl](files/mr2-visor-mount-v2.stl) | STL, mm | v2, taken from the 3MF on December 21, 2026. Superseded. | The older version, with the smaller fillet. |
| MR2 sun visor bracket | STL | Left out: third party | mavera's original, from [Thingiverse](https://www.thingiverse.com/thing:4683461). |

The second v2 plate holds the same part standing on its edge, so I left it out.

## Not recorded

- PAHT-CF print settings and orientation for v5.
- Which side of the car it is on, and the date it was fitted.
