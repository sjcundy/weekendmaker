# 3D printed ring stand for a round wireless charger

My brother had a round VITAL wireless charging pad, and we thought it would look good set into something. In April 2022 I designed a stand shaped like the Green Lantern ring to hold it. It worked out better than planned, because the pad glows green while the phone is charging.

![Phone resting on the green printed ring stand, with green light showing from the pad under it.](media/charger-in-use.webp)

*April 12, 2022. A phone charging on the stand.*

## Applies to

- **Pad:** VITAL Fabric Wireless Charger from The Source, about 99.2 mm across.
- **Other pads:** the recess is 99.2 mm across and 6.7 mm deep. Measure the pad, where its cable comes out and where its light is before you print.

## Design dimensions

![Cross-section of the ring, showing the 108.8 mm outside width, 99.2 mm recess, 89.6 mm opening and 17.4 mm height.](media/dimensions.svg)

*Drawn from the v2 print file. I haven't measured a printed stand.*

| Feature | Design size |
| --- | --- |
| Overall | 108.8 × 130.8 × 34.8 mm |
| Pad recess | 99.2 mm across, 6.7 mm deep |
| Ledge under the pad | Leaves an 89.6 mm opening |
| Height of the ledge | 10.7 mm above the desk |
| Wall around the pad | 4.8 mm |
| Cable notch | 15 mm wide |
| Emblem | Raised 2 mm on the front face |

The recess is the same size as the pad. The Fusion file has a 0.7 mm clearance setting, but it isn't added to the recess. If your print comes out tight, make the pad diameter a little bigger.

## Materials and printer

| Item | What I used |
| --- | --- |
| Printer | Elegoo Neptune 2S with a 0.4 mm nozzle |
| Filament | Green 1.75 mm AMZ3D PLA |
| Slicer | Cura, with a modified CHEP FF profile at 0.28 mm |

## Print and fit

1. Measure your pad's width and thickness. If they're different, change `wirelesspad_diameter` and `wirelesspad_thickness` in the Fusion file.
2. Slice the v2 file with the ring flat on the bed. The underside of the ledge slopes, so the saved project doesn't use supports.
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

4. Set the pad on the ledge from above, with its cable in the notch. Don't force it, and make sure the cable isn't pinched.
5. Plug it in and set a phone on it. Check that it shows it is charging, and that the light is visible.
6. *Reference:* feel the pad and the phone after the first few minutes. If either gets hotter than it did without the stand, stop using it. PLA starts to soften at around 60 °C.

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Wireless Charger - Green Lantern Ring v2.3mf](files/Wireless%20Charger%20-%20Green%20Lantern%20Ring%20v2.3mf) | Cura project | v2, April 14, 2022 | Ready to slice |
| [Wireless Charger - Green Lantern Ring v2.f3d](files/Wireless%20Charger%20-%20Green%20Lantern%20Ring%20v2.f3d) | Fusion | v2 | Editable design. It matches the print file |

I also posted it on [Printables](https://www.printables.com/model/183346-green-lantern-ring-wireless-charger-stand) and [Thangs](https://thangs.com/designer/sjcundy/3d-model/Wireless%20Charger%20-%20Green%20Lantern%20Ring%20v2.3mf-61458). This is a fan project. Green Lantern and its emblem belong to DC Comics.

## Not recorded

- The pad's model number.
- Which revision is in the photo. It was taken two days before the v2 print file was saved.
- Charging speed or temperature with the pad in the stand.
