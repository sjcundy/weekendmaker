# 3D printed dividers for Craftsman and Princess Auto parts drawers

I pick up small parts cabinets now and then, and they don't always come with the inserts that split up the drawers. In April 2022 I drew three sizes so I could print them as needed. They are for a Princess Auto Powerfist 12-drawer cabinet, a Craftsman system with nine large drawers and a Craftsman 30-drawer organizer.

![Two clear drawers with black dividers in their slots, the large one holding sandpaper and the small one holding screws.](media/figure-01.webp)

*April 29, 2022. Craftsman drawers, with three dividers in the large one and two in the small one.*

## Applies to

| Cabinet | File to try |
| --- | --- |
| Princess Auto Powerfist 12-drawer parts cabinet | Princess Auto v2 |
| Craftsman 30-drawer organizer | Craftsman small |
| Craftsman system with nine large drawers | Craftsman medium, going by the drawer widths. I haven't confirmed it |

The cabinets may have changed since 2022. Measure your drawer before you print.

![Black Craftsman cabinet with thirty small labelled drawers, stacked on one with wide drawers.](media/craftsman-cabinets.webp)

*May 22, 2026. The 30-drawer organizer, with the top row of the nine-drawer one below it.*

## Design dimensions

| Divider | Width | Height | Thickness |
| --- | --- | --- | --- |
| Craftsman small | 51.5 mm | 30 mm | 1.6 mm |
| Craftsman medium | 107.25 mm | 48 mm | 1.6 mm |
| Princess Auto | 48 mm | 33.5 mm | 1.2 mm plate, 2.35 mm at the two raised strips |

The Craftsman dividers are plain flat plates. I made each one 4 mm shorter than the drawer height in the design, which is 34 mm for the small one and 52 mm for the medium one. The Princess Auto divider has 5 mm rounded corners and two raised strips, 2 mm wide and about 13.5 mm long. These sizes are from the print files. I haven't measured a printed one.

## Materials and printer

| Item | What I used |
| --- | --- |
| Printer | Elegoo Neptune 2S with a 0.4 mm nozzle |
| Filament | Black 1.75 mm Overture PLA |
| Slicer | Cura, with a modified CHEP FF profile at 0.28 mm |

## Print and fit

1. Measure across the drawer from the bottom of one slot to the other, the width of the slot, and the height you have below the rim.
2. Pick the closest file. To change a size, open the Fusion file. The Craftsman design has separate width, depth and height parameters for the small and medium drawers.
3. Print one divider lying flat. Use the saved settings below as a starting point.

   | Saved Cura setting | Value |
   | --- | --- |
   | Layer height | 0.28 mm, including the first layer |
   | Line width | 0.45 mm |
   | Wall thickness | 0.9 mm |
   | Top and bottom | 3 layers each |
   | Infill | 25% cubic |
   | Temperatures | 200 °C for the small Craftsman and Princess Auto files, 205 °C for the medium one, 60 °C bed |
   | Speed | 60 mm/s print, 50 mm/s outer wall, 25 mm/s first layer |
   | Retraction | 6 mm |

4. Slide it into the slots. It should go in without bowing the drawer walls, and the drawer should still close.
5. Print the rest.

I also played with Fusion's emboss tool on one of these. The three print files are the plain versions.

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Craftsman - Small.3mf](files/Craftsman%20-%20Small.3mf) | Cura project | 2022 | 51.5 × 30 mm divider |
| [Craftsman - Medium.3mf](files/Craftsman%20-%20Medium.3mf) | Cura project | 2022 | 107.25 × 48 mm divider |
| [N2_Princess Auto - Small Parts Bin Separator v2.3mf](files/N2_Princess%20Auto%20-%20Small%20Parts%20Bin%20Separator%20v2.3mf) | Cura project | v2 | 48 × 33.5 mm divider |
| [Small Parts Bin Separators v7.f3d](files/Small%20Parts%20Bin%20Separators%20v7.f3d) | Fusion | v7 | Editable Craftsman dividers |
| [Princess Auto - Small Parts Bin Separator v2.f3d](files/Princess%20Auto%20-%20Small%20Parts%20Bin%20Separator%20v2.f3d) | Fusion | v2 | Editable Princess Auto divider |

I also posted them on [Printables](https://www.printables.com/model/183369-small-parts-bin-separators) and [Thangs](https://thangs.com/designer/sjcundy/3d-model/Small%20Parts%20Bin%20Separator%20v2.3mf-61455).

## Not recorded

- A test of the medium divider in the nine-drawer cabinet. The small drawer in the first photo has the same label as one in my 30-drawer organizer, so I know where that one goes. The large drawers are about twice as wide as the small ones, and so is the medium divider.
- The size of the slots in each drawer, and how much clearance the dividers have.
