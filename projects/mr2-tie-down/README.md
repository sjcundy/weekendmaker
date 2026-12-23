# 1991 MR2 battery tie-down: custom steel bracket with cut files

I designed a battery tie-down for my 1991 Toyota MR2 Turbo (SW20), had SendCutSend cut and bend the two steel pieces, and installed it on the car. My notes list the original Toyota bar and its J-bolt as discontinued, so I drew my own. It was on the car by May 31, 2026, and I recorded the installation as working on June 24.

![The yellow SendCutSend battery tie-down installed across the top of the MR2 battery.](media/installed-bracket.webp)

*May 31, 2026. The installed two-piece yellow bracket, showing the front mount, cross angle and far mounting point.*

## Applies to

- **My car:** 1991 MR2 Turbo (SW20 chassis), with the battery in the front.
- **Battery:** the bar runs across the narrow top of the battery, front to back. The cross angle hooks over the front edge. The design leaves 198 mm from the inside of the angle to the end of the fork.
- **To see if yours matches:** measure from the centre of the front mounting hole to the J-bolt or stud behind the battery, and the height difference between the front mount and the top of the battery. The slot gives some room front to back. The height is fixed by the bends.

These are design dimensions from my Fusion model. I haven't measured the finished bracket, so check them against your car before ordering metal.

| Toyota part, from my notes | Number | Note |
| --- | --- | --- |
| Battery clamp bar | 74404-17080 | Discontinued |
| Battery J-bolt | 74451-17010 | Discontinued. M6 × 1.0, about 200 mm long |
| J-bolt nut | 90179-06097 | M6, 10 mm hex |
| Clamp bar bolt | 91666-40616 | M6 × 16, replaced by 91661-60616 |

I took these numbers from a parts diagram. Confirm them with a dealer before you order.

## The design

![Fusion view of the finished tie-down with a round eye at one end, a fork at the other and an angle under the bar.](media/design-3d.webp)

*April 27, 2026. The bar has a flange along each side to stiffen it. The angle sits underneath and two rivets hold them together.*

![Dimensioned top and side views of the MR2 battery tie-down.](media/dimensions.webp)

*Sizes from the SendCutSend version of my v19 model.*

| Feature | Design size |
| --- | --- |
| Overall length | 250 mm |
| Eye centre to the open end of the fork | 241 mm |
| Bar width and height | 25 mm wide, 11.6 mm high including the flanges |
| Eye | 6.5 mm hole in an 18 mm round end |
| Fork | Slot 6.8 mm wide and 15.9 mm deep |
| Drop from the bar to the eye | 30.1 mm, through two 55° bends |
| Angle | 76.2 mm (3 in) long, 25.4 mm (1 in) on each side |
| Rivet holes | Two at 3.4 mm, 10 mm apart. The first is 50.4 mm from the eye centre. |
| Material | 0.074 in (1.88 mm) cold-rolled mild steel, both pieces |

The 6.5 mm hole and 6.8 mm slot are clearance for M6 hardware.

## Parts, materials and tools

| Item | Details | Status |
| --- | --- | --- |
| Main bracket | 0.074 in cold-rolled mild steel (A36/1008), four bends, from [SendCutSend](https://sendcutsend.com) | Fitted |
| Angle bracket | Same steel, one bend | Fitted |
| Finish | Gloss yellow powder coat, listed on my first order | The fitted bracket is yellow |
| Two blind rivets | The model uses [McMaster-Carr 97519A020](https://www.mcmaster.com/97519A020/), zinc-plated, for a 1/8 in hole | Fitted. The brand I used isn't recorded. |
| Front bolt and rear nut | A flanged hex bolt at the eye and a nut at the fork | Fitted. Sizes not recorded. |

You need a blind rivet tool, and a socket for the bolt and nut. A 10 mm socket fits the Toyota nut in the table above.

## Make and fit one

I placed two SendCutSend orders for these two parts. The first was on May 2, 2026 and arrived May 7. The second was on May 19 and arrived May 29. The fitted bracket is most likely the second one, since I opened the install job the day it arrived and photographed it on the car two days later. The model already had the 250 mm length and 25 mm width before the first order, so those sizes apply to both.

1. **Check the size on the car.** Compare the eye, fork, height and battery clearance with the drawing. The v13 3MF below has both parts at full size if you want a printed test piece first, and the [test-fitting procedure](../../bench/test-fitting-printed-parts.md) covers the method.
2. **Order the two pieces.** Upload the [main bracket](files/sendcutsend-main-bracket-fusion-v19.step) and the [angle bracket](files/sendcutsend-angle-bracket-fusion-v19.step). Choose 0.074 in cold-rolled mild steel, and confirm the preview shows four bends on the bar and one on the angle.
3. **Choose a finish.** Bare mild steel rusts. Powder coat adds thickness, so check that the rivets still pass through both pieces.
4. **Rivet the angle under the bar.** Line up the two holes, with the angle pointing down on the eye side. Pull both rivets. On mine they went in after the coating, so the heads are bare metal.
5. **Fit it to the car.** *Reference, general practice:* work with the ignition off, and keep the bar and your tools away from the battery terminals. Metal across the two terminals is a direct short.
6. **Set the fork first,** around the J-bolt at the back, then lower the angle over the front edge of the battery. Bolt the eye to the front mount.
7. **Tighten evenly until the battery can't move.** *Reference:* stop there. Overtightening can bow the bar or crack the battery case. I didn't record a torque.
8. **Check the clearances.** The bar must not touch either terminal or cable clamp, and the closed lid must not press on it.

## Where the records disagree

| Question | What each source says | Go by |
| --- | --- | --- |
| How long is it? | April 15 parameters: 195 mm overall and 181 mm between centres. April 23 parameters, the April 28 print file and v19: 250 mm and 241 mm. | 250 mm and 241 mm. My notes say the April 15 sizes came from photos and AI suggestions, not from a part. |
| Is 241 mm the distance between centres? | The parameter is named "hole centre to fork centre". In the solid model, 241 mm ends at the open end of the fork. | Eye centre to the end of the fork. The round end of the slot is centred at 228.5 mm. |
| How deep is the fork slot? | The parameter says 25 mm. The solid model measures 15.9 mm. | 15.9 mm |
| How thick is the steel? | April 23 parameters: 2.0 mm, for a different supplier. SendCutSend version and invoice: 0.074 in. | 0.074 in (1.88 mm) |

## What changed along the way

The first version, on April 15, was 195 mm long with a narrow waist and a separate 1.6 mm tab. By April 23 it was the straight 250 mm bar with side flanges. The model then split into two versions, one in 2.0 mm steel and one set up for SendCutSend's 0.074 in steel and bend sizes. I ordered the second.

![Fusion flat pattern of the main bracket with the fork at the left and the eye at the right.](media/flat-pattern.webp)

*May 19, 2026. The main bracket flat, before bending. The dashed lines are the four bends.*

## How it is holding up

I closed the job on June 24, 2026, with the bracket installed and working. I haven't recorded a load test. At each battery check, try to move the battery by hand, and look at the two rivets, the front bolt and the rear nut for looseness or rust.

## Files

| File | Format | Revision | What it is for |
| --- | --- | --- | --- |
| [sendcutsend-main-bracket-fusion-v19.step](files/sendcutsend-main-bracket-fusion-v19.step) | STEP | v19, exported December 21, 2026 | Current. The bar, for cutting and bending |
| [sendcutsend-angle-bracket-fusion-v19.step](files/sendcutsend-angle-bracket-fusion-v19.step) | STEP | v19, exported December 21, 2026 | Current. The cross angle |
| [mr2-tie-down-v13.3mf](files/mr2-tie-down-v13.3mf) | 3MF | v13, April 28, 2026 | Both parts and the rivets, same outside sizes as v19. For a test print. The saved print settings aren't a tested profile. My account number is blanked in this copy. |
| [parameters-2026-04-23.csv](files/parameters-2026-04-23.csv) | CSV | April 23, 2026 | Superseded. 250 mm design in 2.0 mm steel. |
| [tie-down-2mm-assembly-2026-04-23.step](files/tie-down-2mm-assembly-2026-04-23.step) | STEP | April 23, 2026 | Superseded. Both parts in 2.0 mm steel. |
| [parameters-2026-04-15-superseded.csv](files/parameters-2026-04-15-superseded.csv) | CSV | April 15, 2026 | Superseded. The 195 mm design. Don't build from it. |
| Fusion model | F3D | v19 | Left out: private. It has a folder path from my computer saved inside. The two STEP files above have the same parts. |

The two current STEP files came from the saved v19 model. I haven't compared them with the exact files I uploaded for either order.

## Not recorded

- What changed between the two orders, and the finish on the second.
- Rivet brand and grip length, the bolt and nut sizes, and any torque.
- The finished bracket's measured size and its clearance to the terminals.
