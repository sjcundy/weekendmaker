# 3D printed front light bracket for a Voltbike e-bike

My dad picked up an older Voltbike e-bike that had been crashed on its first outing, which broke the front light. My kids and I rode it for a couple of years and I could never find a replacement bracket. After I got my first 3D printer in spring 2022, I learned the basics of Fusion 360 and made one. It sits on the front of the frame above the fender and holds the light at the end of its arm.

![Two views of the bracket model, an L-shaped arm with a slot in one leg and a toothed ring for the light at the other end.](media/model.webp)

*Rendered from the print file. I don't have a photo of the printed bracket on the bike.*

## Applies to

- **Bike:** an older Voltbike e-bike with the front light on the frame above the fender. I didn't record the model or year.
- **Light:** the original Voltbike light, which has a toothed joint held by one bolt.

Compare your frame and light with the dimensions below before you print. I can't tell you which other models it fits.

## Design dimensions

![Side profile of the bracket, 60 by 51.5 mm, with an 11 mm leg, 12 mm arm, 8.5 mm lip and a nut pocket 7 mm across flats.](media/dimensions.svg)

*Drawn from the v2 print file. I haven't measured a printed bracket.*

| Feature | Design size |
| --- | --- |
| Overall | 60 × 51.5 × 21 mm |
| Lip at the bottom of the leg | 8.5 mm long, 1.5 mm thick |
| Height inside the arm | 38 mm |
| Slot in the leg | 6 × 16.25 mm. I think this is for the frame bolt |
| Back of the leg | Hollowed by about 1.5 mm. I think that was to sit against the round frame |
| Light joint | 15 mm across |
| Ring of teeth | 11.5 mm outside, 9 mm inside |
| Sleeve through the teeth | 6 mm outside |
| Bolt hole for the light | 4.4 mm |
| Nut pocket | 7 mm across flats, 3.8 mm deep |

*Reference:* the hole and the pocket are the right size for an M4 bolt and a standard M4 nut. I didn't record what I used.

## Materials and printer

| Item | What I used |
| --- | --- |
| Printer | Elegoo Neptune 2S with a 0.4 mm nozzle |
| Filament | Black 1.75 mm Overture PLA |
| Slicer | Cura |

## Print and fit

1. Compare the slot, the lip and the light joint with your bike. Do this with the bike standing still and switched off.
2. Slice the v2 file. It is saved lying on its side, with the nut pocket on the bed and the teeth facing up.
3. Choose the settings. The saved project and my listing don't agree.

   | Source | Layer height |
   | --- | --- |
   | Saved v2 project | 0.28 mm, with 0.9 mm walls, 3 top and bottom layers, 25% cubic infill, 200 °C nozzle and 60 °C bed. No supports |
   | My Printables listing | Cura's Normal 0.20 mm profile |

   I don't know which one I used for the bracket on the bike. I'd go with 0.20 mm, because the teeth are small.
4. Bolt the leg to the frame through the slot. Slide it up or down to clear the fender, then tighten it.
5. Put the nut in the pocket, fit the light against the teeth, set its angle and tighten the bolt.
6. Turn the handlebars fully both ways. Check that nothing touches the light, the bracket or the wire.
7. Check the bolts and look for cracks after the first ride, and now and then after that.

*Reference:* PLA goes soft in a hot car or strong sun and gets brittle over time. PETG or ASA would be a better choice for a part that lives outside.

## What I learned

The teeth on my bracket are larger than the ones on the original. They still grip well enough to keep the light from slipping once the bolt is tight.

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Voltbike e-Bike Front Light Mount v2.3mf](files/Voltbike%20e-Bike%20Front%20Light%20Mount%20v2.3mf) | Cura project | v2, April 14, 2022 | Ready to slice |
| [e-Bike Front Light Mount v2.f3d](files/e-Bike%20Front%20Light%20Mount%20v2.f3d) | Fusion | v2 | Editable design. It matches the print file |

I also posted it on [Printables](https://www.printables.com/model/183241-voltbike-front-light-mount-for-voltbike-e-bike) and [Thangs](https://thangs.com/designer/sjcundy/3d-model/Voltbike%20e-Bike%20Front%20Light%20Mount%20v2.3mf-61446).

## Not recorded

- The bike's model and year.
- The bolt and nut sizes at the frame and the light.
- How long the bracket lasted.
