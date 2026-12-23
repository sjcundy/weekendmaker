# 3D printed tray for an Arduino Uno R3 and a breadboard

In April 2022 I was getting back into electronics and didn't want my Uno and breadboard sliding around the desk. This tray holds both, with a bay beside the Uno for loose parts. I can pick the whole circuit up and move it when I need the desk for something else. There are left and right versions, so you can choose which side the USB cable comes out.

![An Elegoo Uno connected by USB beside a breadboard in its black tray.](media/figure-01.webp)

*April 29, 2022. The left version, with the breadboard at the back.*

## Applies to

- **Controller:** Elegoo Uno R3. The four pins follow the standard Uno R3 hole pattern, so other full-size Uno R3 boards should fit. I've only used the Elegoo.
- **Breadboard:** a full-size 830-point style board. The bay is 165.45 × 56.8 mm in v4. Measure yours, because the width varies between brands.
- **Not for:** the Mega 2560, which is longer and needs a different tray.

## Design dimensions

![Plan of the left tray, showing the 165.45 by 56.8 mm breadboard bay, 93.8 mm parts bay and 69.3 mm Uno bay.](media/dimensions.svg)

*Drawn from the left v4 print file. I haven't measured a printed tray.*

| Feature | Design size |
| --- | --- |
| Overall | 170.25 × 118.34 × 10.9 mm |
| Walls and floor | 2.4 mm |
| Breadboard bay | 165.45 × 56.8 mm |
| Uno bay | 69.3 × 54 mm |
| Parts bay | 93.8 × 54 mm |
| Uno support pins | 3.9 mm shoulder with a 2.5 mm pin on top |
| Finger notches | 15 mm radius, one at each end of the breadboard bay |

The Uno sits on the four shoulders and the thin pins go up through its mounting holes. There are no screws.

## Materials and printer

| Item | What I used |
| --- | --- |
| Printer | Elegoo Neptune 2S with a 0.4 mm nozzle |
| Filament | Black 1.75 mm Overture PLA |
| Slicer | Cura, with a modified CHEP FF profile at 0.28 mm |

## Print and fit

1. Choose a side. Hold the tray with the breadboard at the back. The left version has the Uno on your right, and the right version is its mirror image.
2. Measure your breadboard against the bay. Look for tabs on its edges too. The v4 wall has three notches for them.
3. Slice the v4 file, floor down. Use these saved settings as a starting point.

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

4. Lower the Uno onto the four pins. It should drop on without bending. If one pin is off, trim that pin. Don't force the board.
5. Check that the USB and power plugs go in without touching the wall.
6. Drop in the breadboard. The finger notches are for lifting it out again.

![The tray in use, with the Uno powered by USB and a lit LED on the breadboard.](media/in-use.webp)

*May 10, 2022. The tray in use with an LED, a light sensor and a potentiometer.*

## What I learned

When I first checked the bottom left pin, it didn't line up with the Uno models I'd found online. It was about 0.2 mm off to the right. I adjusted it and the board fit. I'm not sure if that was the Elegoo board or the model. The saved print files match the standard Uno pattern to within what I can measure in them, so I can't show that adjustment in the files.

I made two versions. In v4 the breadboard bay is 0.35 mm wider and the Uno sits 0.7 mm higher than in the earlier one.

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [Left v4](files/Left%20-%20Elegoo%20Arduino%20Uno%20R3%20Breadboard%20Workspace%20-%20v4.3mf) | Cura project | v4, May 3, 2022 | Uno on the right, breadboard at the back |
| [Right v4](files/Right%20-%20Elegoo%20Arduino%20Uno%20R3%20Breadboard%20Workspace%20v4.3mf) | Cura project | v4, May 3, 2022 | Mirror image of the left tray |
| [Left, earlier](files/Left%20-%20Elegoo%20Arduino%20Uno%20R3%20Breadboard%20Workspace%20-%20earlier.3mf) · [Right, earlier](files/Right%20-%20Elegoo%20Arduino%20Uno%20R3%20Breadboard%20Workspace%20-%20earlier.3mf) | Cura project | May 1, 2022 | Superseded by v4. Saved with 0.12 mm layers |
| [parameters.csv](files/parameters.csv) | CSV | 2022 | The Fusion parameters: breadboard size, thickness and clearance |
| [uno-workspace-v5.step](files/uno-workspace-v5.step) | STEP | v5, exported December 23, 2026 | Both trays as solid parts, to edit in any CAD program |
| [uno-pcb-mount-v3.step](files/uno-pcb-mount-v3.step) | STEP | v3, exported December 23, 2026 | Separate Uno mount I used as a reference, with its screws |
| Fusion designs for both | Fusion | Left out: private | They have personal details saved in them. The STEP files have the same shapes |

I also posted the tray on [Printables](https://www.printables.com/model/183371-elegoo-arduino-uno-r3-and-breadboard-workspace) and [Thangs](https://thangs.com/designer/sjcundy/3d-model/Elegoo%20Arduino%20Uno%20R3%20and%20Breadboard%20Workspace-64496).

## Not recorded

- Which revision is in the photos. The first photo is from April 29 and the saved files are from May 1 and May 3, so that tray is an earlier print.
- The brand and exact size of my breadboard.
