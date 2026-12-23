# Electronics bench settings: soldering, hot air, hot plate and meters

**Last updated:** December 23, 2026

Operating procedures, preset tables, rework sequences and test-instrument guides
for the bench. Equipment inventory is in
[Electronics bench equipment and consumables](../tools/electronics-bench.md). Use the project parts list for components. [Testing transistors and MOSFETs](electronics-transistor-diode-tests.md) is a separate bench note.

The iron, hot-air and power-supply presets are starting points for my equipment. I haven't set up or tested the hot-air curve profile yet. ⚠️ marks a value or check I'm not sure of. Use the equipment manual and part limits for the actual job.

Equipment model names appear below. Use the manual for the exact model in hand. This is a reference for the workshop’s low-voltage DC projects.

---

## Index

1. [Bench Safety Defaults](#1-bench-safety-defaults)
2. [ESD Handling Defaults](#2-esd-handling-defaults)
3. [Which Heat Tool for Which Job](#3-which-heat-tool-for-which-job)
4. [Soldering Station — AIFEN A902](#4-soldering-station--aifen-a902)
5. [Backup Equipment (Stored)](#5-backup-equipment-stored)
6. [Hot Air Rework — MECHANIC AirNova](#6-hot-air-rework--mechanic-airnova)
7. [Hot Plate](#7-hot-plate)
8. [SMD Paste-and-Place Reflow Sequence](#8-smd-paste-and-place-reflow-sequence)
9. [SMD Rework Sequence](#9-smd-rework-sequence)
10. [Bench Power Supplies and Smoke Test](#10-bench-power-supplies-and-smoke-test)
11. [Microscope — Andonstar AD249S-M](#11-microscope--andonstar-ad249s-m)
12. [Test Instruments](#12-test-instruments)
13. [Component Testing Quick Reference](#13-component-testing-quick-reference)
14. [Fault-Finding Techniques](#14-fault-finding-techniques)
15. [Flux, Cleanup and Consumables Practice](#15-flux-cleanup-and-consumables-practice)
16. [Common SMD Component Markings](#16-common-smd-component-markings)

---

## 1. Bench Safety Defaults

- Use the fume extractor for soldering, flux work and hot air rework.
- Wear eye protection when clipping leads, desoldering, using solder wick or
  working with pressurized solder joints.
- Treat hot air nozzles, hot plate surfaces and freshly reflowed boards as burn
  hazards. The AirNova nozzle stays hot after the display reads below 100 °C.
- Return the AirNova handle to its cradle, never the bench: the cradle triggers
  its cool-down and sleep. Leave the power switch on until it shows sleep
  (below 100 °C), then switch off.
- Keep the AirNova nozzle at least 2 mm from the work (manual minimum).
- Wash hands after handling leaded solder or contaminated cleanup materials.
- Keep IPA away from hot surfaces, sparks and energized circuits.
- Use a charger and mode specified for the cell. Charge where you can see the cell on a suitable surface. Set aside damaged, swollen or unidentified cells. [Health Canada lithium-ion battery guidance](https://www.canada.ca/en/health-canada/services/household-products/battery-safety/lithium-ion.html)

---

## 2. ESD Handling Defaults

- Use ESD tweezers for SMD components.
- Keep ICs, MOSFETs and microcontrollers in ESD packaging until use.
- Ground yourself before handling sensitive parts.
- Avoid sliding loose ICs or MOSFETs across silicone mats unless the mat is
  ESD-rated.

---

## 3. Which Heat Tool for Which Job

| Job | First choice | Notes |
|---|---|---|
| 0201/0402 passives, fine-pitch touch-up | A902 with the C115 handle (I or SI tip) or C210-I | Microscope on; flux first |
| 0603–1206 passives, SOT-23, SOIC, TSSOP | A902 with C210 | Drag-solder fine pitch with the C210-2.5K knife |
| QFN, packages with thermal pads, shields | AirNova (CH2) with hot plate preheat | An iron cannot reach under a thermal pad |
| Through-hole, headers, wires to about 18 AWG | A902 with C245 | C245-IL for pins; C245-4.6KL for larger pads |
| Ground-plane joints, large connectors, 14–16 AWG wire, lugs | A902 with C245-4.6KL (CH2/CH3) | Add hot plate preheat for multilayer boards |
| TO-252 (DPAK) / TO-220 tab on copper pour | Hot plate preheat + AirNova CH3, or C245-4.6KL + preheat | Tab pinout never assumed ⚠️ (check the exact part datasheet) |
| Full-board SMD reflow (fits 100 × 100 mm) | Hot plate | See §7–§8 |
| Removing a multi-pin part from a populated board | AirNova curve mode or CH2 + hot plate preheat | See §6.5, §9 |
| Heat shrink | SEEKONE mini heat gun (260 °C) | Keeps the AirNova for rework |

---

## 4. Soldering Station — AIFEN A902

Dual-channel station (area A and area B), 100–450 °C, 350 W maximum. It accepts
JBC-style C115, C210, C245 and C470 cartridges. The heater and sensor are built
into each cartridge, so the tip is the heater: swap tips by pulling the cartridge
out of a cool handle with the power off, and push the new one in.

I have three handles. The C245 and C210 are fitted, and the
C115 is a separate handle kept beside the station.

| Position | Handle | Notes |
|---|---|---|
| Left channel | C245 | Fitted |
| Right channel | C210 | Fitted |
| — | C115 | Separate handle; swap it onto the right channel in place of the C210 when needed |

### 4.1 Station Operation (from the manual)

| Action | How |
|---|---|
| Power on | Display shows `---` (standby) until a handle is lifted |
| Set temperature | ▲/▼ in that channel's area: one press = 1 °C, hold >1 s to run |
| Save to memory | After setting, long-press CH1, CH2 or CH3 in that area |
| Recall memory | Short-press (<1 s) CH1, CH2 or CH3 in that area |
| °C / °F | Short-press SET while working |
| Calibrate | Long-press SET in area A or B while working; ▲/▼ to offset; SET to save |
| Turn one channel off/on | While working, hold that area's ▲ and ▼ together |
| Key lock on/off | Power off; hold area A CH1; switch on |
| Buzzer on/off | Power off; hold area A CH2; switch on |
| Standby temperature | Power off; hold CH3 in area A or B; switch on; choose 0 / 150 / 180 / 200 / 250 / 280 °C (0 = standby off); short-press CH3 to save |

Each channel has its own three memories, so the presets in §4.4 are set per
handle. A memory belongs to the channel, not the handle: when the C115 handle
replaces the C210 on the right channel, the right channel's memories still apply
(use CH1, §4.4). Swap handles only with the station off (manual warning).

### 4.2 Cartridge Classes — What Each Is For

| Cartridge | Thermal mass | Best for | Avoid |
|---|---|---|---|
| **C115** (nano) | Very low | 0201/0402, fine-pitch pins, phone and laptop board jumpers, rework next to plastic connectors, work under the microscope | Anything on a ground plane; THT; wire. It drops temperature instantly on copper |
| **C210** (precision) | Low | 0402–1206 passives, SOT-23/SOT-223 signal pins, SOIC/TSSOP/QFP drag soldering, fine wire jumpers, small THT signal pins | Ground-plane pads, connectors, wire larger than about 22 AWG |
| **C245** (general) | High | Through-hole, pin headers, connectors, ground-plane joints, wire to about 14 AWG, large electrolytics, tab assists with preheat, desoldering with braid | 0402 and fine pitch (tip is too large) |

### 4.3 Tip Selection Guide

These are the tips I have. Shapes are read from the usual meaning of the
suffix letters; confirm by eye ⚠️ (I = fine conical, S = bent, L = long, K = knife).

| Tip | Likely shape ⚠️ | Use |
|---|---|---|
| C115-I | Fine conical | 0201/0402, fine pins, jumper wire under the microscope |
| C115-SI | Bent fine conical | Same jobs where a straight tip cannot reach |
| C115-K | Small knife | Bridges on fine-pitch pins, tiny pads |
| C210-I | Fine conical | 0402–0805 touch-up, SOT-23, jumper wire |
| C210-IS | Bent fine conical | Angled access beside tall parts, working under the microscope |
| C210-2.5K | 2.5 mm knife | Drag soldering SOIC/TSSOP/QFP, clearing bridges, 0805–1206, SOT-223, small THT |
| C245-IL | Long fine conical | THT pins and headers between tall parts |
| C245-SIL | Long bent conical | Angled access to THT pins |
| C245-4.6KL | 4.6 mm knife, long | Ground planes, connectors, 14–18 AWG wire, lugs, braid work, tabs with preheat |

Rule of thumb: pick the largest tip that fits the joint without touching
neighbours. A tip that is too small needs more heat and longer dwell, and that
lifts pads.

**Tips to leave fitted** (most-used; swap for the job, then put these back):

| Handle | Leave fitted | Why | Swap to |
|---|---|---|---|
| C245 (left) | **C245-4.6KL** | The C245 is for heavy joints: THT, headers, connectors, ground pads, wire and braid. The flat face moves the most heat; the edge still reaches single header pins | C245-IL / SIL for pins crowded between tall parts |
| C210 (right) | **C210-2.5K** | It covers most hobby SMD: 0603–1206, SOT, SOIC/TSSOP drag soldering, bridge removal and light THT. A knife has more contact area than a conical tip, so it needs less heat | C210-I for 0402 and single fine pins; C210-IS for angled access |
| C115 (spare handle) | **C115-I** | The C115 only comes out for the finest work: 0201/0402, fine pins and jumper wire | C115-K for bridges on fine pitch; C115-SI for angled access |

There is no mid-size C245 chisel (about 2–3 mm): the 2.5K on the C210
or the 4.6KL on the C245 covers that range.

### 4.4 Memory Presets (leaded Sn63/Pb37 unless noted)

JBC-style cartridges sense temperature at the tip and recover fast, so they work
about 20–40 °C lower than my old FX888D settings.
Adjust by joint behaviour (the solder should flow within 1–3 s).

**C210 handle (right channel)**

| Memory | Temp | Use |
|---|---|---|
| CH1 | 300 °C | Fine SMD: 0402–0805, SOT-23, fine-pitch pins, jumper wire |
| CH2 | 330 °C | General SMD, drag soldering SOIC/TSSOP/QFP, small THT signal pins |
| CH3 | 360 °C | Lead-free rework of commercial boards (C210 sizes) |

**C245 handle (left channel)**

| Memory | Temp | Use |
|---|---|---|
| CH1 | 330 °C | Through-hole, headers, wires to about 22 AWG |
| CH2 | 360 °C | Ground-plane joints, connectors, 18–14 AWG wire, general lead-free work |
| CH3 | 400 °C | Heavy thermal mass: lugs, large tabs (with preheat), lead-free heavy joints. Short dwell only |

**C115 handle (on the right channel in place of the C210):** use CH1 (300 °C), or
dial 280–300 °C. Avoid CH3.

**Tip maintenance:** set 250 °C manually (manual procedure); no memory is used for it.

**Lead-free solder:** add about 30–40 °C to the leaded value and keep dwell short.

### 4.5 Standby

- Set standby to **180 °C** on each channel: low enough to protect the tip,
  quick to recover.
- Both channels drop to standby when the handle sits in its cradle. I checked this
  with the C210, because the Spanish section of the manual says standby works only
  with the C245.

### 4.6 Tip Maintenance Protocol

**Start of session:**

1. Recall the working memory (CH1 or CH2).
2. Wipe on the brass cleaner.
3. Apply fresh solder and confirm the tip wets evenly.

**During the session:**

- Wipe on brass between joints as needed; re-tin before pausing or before a
  large joint.
- Do not knock the handle on the bench to clear solder (manual warning: it
  damages the cartridge).

**Restoring a dull or oxidized tip (manual procedure):**

1. Set 250 °C and let it stabilize.
2. Clean with brass wool and inspect.
3. If the tinned area has black oxide, apply fresh solder, wipe, and repeat until
   it is gone, then re-tin.
4. Use FS100-01 tip tinner only if fresh solder alone will not wet the tip.
5. Never file a tip. Replace a cartridge that is deformed or heavily pitted.

**End of session:**

1. Wipe on brass.
2. Leave a generous coat of fresh solder on the tip.
3. Power off.

### 4.7 Temperature Check

- The station's calibration is set by long-pressing SET (§4.1). Only change it
  against a proper tip thermometer reading.
- The BlueStars Type K bead probe on the OWON (§12.1) gives a rough tip check:
  tin the bead, hold the tip on it for 3–5 s and read the peak. Expect a reading
  10–20 °C low because the bead and lead draw heat ⚠️. Treat it as a sanity
  check, not a calibration.
- A dedicated soldering-tip thermometer (Hakko FG-100 class) is the right tool for
  calibration. It is not on the bench.

---

## 5. Backup Equipment (Stored)

I keep these as backups, in storage:

- **Hakko FX888D-23BY** soldering station with T18 tips (B, D16, K, BR02).
  Typical leaded settings: 315 °C fine SMD, 340 °C general, 370 °C heavy.
- **YIHUA 959D** hot air station,
  airflow 1–8.

I don't have a portable iron.

---

## 6. Hot Air Rework — MECHANIC AirNova

1200 W hot air station, 100–500 °C, airflow 1–160. It has three memories
(CH1–CH3), a three-segment curve mode, buttons on the handle, and automatic
cool-down and sleep in the cradle. Its airflow scale (1–160) is not the YIHUA's
1–8: do not carry old airflow numbers across.

### 6.1 Station Operation (from the manual)

| Action | How |
|---|---|
| Set temperature | TEMP ▲/▼ (1 °C per press, hold to run), or the handle's buttons |
| Set airflow | AIR ▲/▼ (1 step per press, hold to run) |
| Save to memory | Set values, then long-press CH1, CH2 or CH3 |
| Recall memory | Short-press CH1, CH2 or CH3 (or from the handle in memory mode) |
| Cold air | Long-press the handle's cold-air button |
| Standard ↔ curve mode | Short-press the mode button on the panel, or OK → Heating mode |
| Settings menu | Short-press OK; long-press OK (or "Return to Homepage") to exit |
| Sleep | Put the handle in the cradle: high-flow cooling until below 100 °C, then sleep (`__`). Lift the handle to wake |
| Swap heater core | Cool and power off; turn the core anticlockwise to the unlock mark, pull it out, insert the new one straight, turn clockwise to lock |

**Error messages:** "HEATING CORE FAILURE" means a heater problem; "THERMOCOUPLE
FAULT" means a sensor problem; "MOTOR FAULT" means a fan problem. Stop and check
before further use.

### 6.2 Settings Menu — Recommended Values

| Setting | Options | Set to |
|---|---|---|
| Heating mode | Standard / Curve | Standard (switch to Curve per job) |
| Language | — | English |
| Sound | On / Off | On (curve mode uses the buzzer) |
| Temperature unit | °C / °F | °C |
| Temperature calibration | ±99 °C | 0 until checked against a thermocouple (§6.6) |
| Sleep air volume | 60–160 (default 100) | 100 (default) |
| Sleep switch | On / Off | On |
| Key speed | 1× / 5× / 10× | 5× ⚠️ (fast enough for temperature, fine enough for airflow) |
| Brightness | 10–100 (default 050) | 050 (default) |
| Handle function | Temp/Air adjust or memory | Temp/Air adjust (my preference) |

### 6.3 Memory Presets

Leaded work with a nozzle matched to the part.

| Memory | Temp | Air (1–160) | Use |
|---|---|---|---|
| CH1 | 320 °C | 40 | Small SMD: 0402–1206 passives, SOT-23, SOIC-8; tight spots next to plastic |
| CH2 | 350 °C | 60 | Multi-pin ICs: SOIC-16, TSSOP, QFN, QFP; RF shields (with preheat) |
| CH3 | 390 °C | 80 | Heavy parts: connectors, TO-252/DPAK tabs on pours, large ground-pad parts (with preheat) |

**Notes:**

- Start low and work up. A part that will not release after 30–40 s needs more
  preheat (hot plate), not just more top heat.
- Too much air moves 0402s and blows neighbours off. Raise temperature before
  airflow on small parts.
- From the manual's limit warnings: very high temperature with very low air
  overheats and discolours the handle tube and ages the heater. Very high air
  carries heat away, so the actual temperature runs below the setting. Keep air at
  25 or above for temperatures over 400 °C ⚠️.
- Hold the nozzle steady and square to the part, 5–10 mm above it ⚠️, moving in a
  small circle on large parts. Use Kapton tape or foil to shield nearby plastic.

### 6.4 Nozzle Selection

Nozzles that fit the AirNova, and what I use each for:

| Nozzle | Status | Best for |
|---|---|---|
| 5 mm straight round | Supplied with the AirNova | 0402–1206 passives, SOT-23, SOIC-8, small QFN |
| 8 mm straight round | Supplied | SOIC-16, TSSOP, QFN up to about 5 mm, small connectors. The everyday nozzle |
| 10 mm straight round | Supplied | QFN/QFP up to about 10 mm, connectors, shields |
| 12 mm straight round | Supplied | Large connectors, multi-part areas, local preheat |
| 14 × 14 mm square | Supplied | Square QFP/TQFP and similar packages with a body of about 14 mm (heats all four pin rows at once) |
| 14 × 17 mm rectangle | Supplied | Rectangular QFP and PLCC packages of about that body size |
| 5 / 8 / 10 mm bent round (SUGON) | Fit and receipt unverified | Same sizes for reaching under overhangs or beside tall parts |

The MECHANIC 861-series sleeves, the 850-type 45° 4 mm nozzle and the YIHUA
8-piece set do not fit. There is no nozzle below 5 mm, so for 0402s in dense areas
use CH1 with the 5 mm nozzle and low air, or use the iron (C210-I or C115-I) with
hot plate preheat.

- A smaller nozzle focuses the heat, so there is less risk to neighbours.
- Never use a nozzle much larger than the target part. The square and rectangular
  nozzles must match the package outline, or they heat the wrong area.

### 6.5 Curve Mode (Profile Reflow) — Not Yet Set Up

Curve mode runs three timed segments. Segments 1 and 2 preheat; segment 3 melts the
solder. When segment 3's time is up, the buzzer sounds and you lift the part. Each
segment has **T** (temperature), **F** (air volume) and **S** (seconds).

**Setting up (from the manual):**

1. Short-press the mode button on the panel to enter curve mode.
2. Long-press CH1, CH2 or CH3 to edit segment 1, 2 or 3. There is one curve, not
   three.
3. TEMP ▲/▼ changes the highlighted value; AIR ▲/▼ moves between T, F and S.
4. Short-press the mode button to save.
5. Segment 3's temperature can also be changed at any time from the handle; that
   change is stored automatically.
6. To run: lift the handle and short-press the handle's start button. Hold the
   nozzle steady over the part until the buzzer sounds, then lift the part.
7. Afterwards, long-press the handle's cold-air button, or return the handle to the
   cradle.

**Profiles to start from (I haven't entered or tested these yet ⚠️):**

| Segment | Leaded (Sn63/Pb37) | Lead-free (SAC) | Purpose |
|---|---|---|---|
| 1 | 150 °C, F 40, 60 s | 160 °C, F 40, 60 s | Warm board and part evenly |
| 2 | 200 °C, F 40, 45 s | 220 °C, F 40, 45 s | Soak and activate flux |
| 3 | 340 °C, F 50, 30 s | 380 °C, F 50, 30 s | Reflow; buzzer = lift the part |

- Store the leaded profile as the default. For lead-free, raise segment 3 from the
  handle and edit segments 1–2 only for long jobs.
- With the hot plate preheating the board from below at 150 °C, shorten segments 1
  and 2 to about 20 s each ⚠️.
- Use curve mode for removing QFN, QFP and shields, where even heat matters more
  than speed. Standard mode with CH1 or CH2 is quicker for passives.

### 6.6 Checking Hot Air and Hot Plate Temperatures

The OWON reads Type K thermocouples (§12.1), and the BlueStars 80BK-A bead probe
fits it.

1. OWON: Temp mode, Load = KITS90, Unit = °C.
2. Tape the bead to a scrap board with Kapton, at the spot the part would sit.
3. Run a preset or curve at the normal nozzle height and log the peak, using Max/Min
   or auto record (e.g. 0.5 s interval).
4. Compare with the setting. Expect the board to read well below the air setting.
   That gap is normal; what matters is that the board passes about 183 °C (leaded)
   or about 217 °C (lead-free) for long enough to reflow.
5. Write down the results, and change the AirNova calibration only if the air
   temperature at the outlet itself is off.

Accuracy: ±(1 % + 2 °C), plus the ±2 °C cold-junction error.

---

## 7. Hot Plate

TLBZK 350 W, 100 × 100 mm surface.

| Use case | Plate setting |
|---|---|
| SMD preheat before hot air rework | 150–180 °C |
| Full-board reflow, Sn63/Pb37 paste | 190–210 °C |
| Lead-free paste (SAC305) reflow | Higher than 230 °C. I haven't done this on the plate, so I have no tested setting ⚠️ |

**Notes:**

- Sn63/Pb37 paste melts at 183 °C, but the board and joints lag the plate. A plate
  setting of 190–210 °C is a practical starting range depending on board mass.
- SAC305 paste melts at 217–220 °C, and the joints have to get hotter than that to
  wet properly. Paste makers give a peak at the joint, not a plate setting:
  [Indium's 10.8HF paste](https://www.indium.com/wp-content/uploads/2025/01/Indium10.8HF-Pb-Free-Solder-Paste-PDS-99040-R12-1.pdf)
  lists 228–260 °C, and [Chip Quik's SMD291SNL](https://static.datasheets.com/doc/9197116-chip-quik-smd291snl-ds.pdf)
  shows 249 °C. Use the data sheet for your paste, stay under the limits of your
  parts, and measure the board with a thermocouple (§6.6).
- Avoid long dwell above reflow temperature; overheating causes oxidation and poor
  joints.
- For full reflow: place parts, bring the plate up, watch the paste go glossy and
  flow, then remove the board promptly once every joint has flowed.
- Boards larger than 100 × 100 mm will not reflow evenly; local preheat still works
  if the target area fits.
- Check the plate's real surface temperature with the thermocouple method in §6.6
  ⚠️ (not yet done).

---

## 8. SMD Paste-and-Place Reflow Sequence

1. Clean pads with IPA to remove oxidation and contamination.
2. Apply solder paste with the syringe: a small dot, no bridges (§15.3 for needle
   gauges).
3. Place parts with ESD tweezers; paste tack holds them.
4. Inspect placement under the microscope before reflow.
5. Check suspect passives with the LCR-ST1 before placing them if they came from
   loose stock.
6. Move the board to the hot plate.
7. Ramp to 150 °C and soak for 60–90 s.
8. Ramp to 190–210 °C for Sn63/Pb37 paste and watch for the paste to go glossy and
   flow.
9. Remove the board promptly once every joint has flowed.
10. Let it cool undisturbed on the silicone mat; do not move it while the solder sets.
11. Inspect every joint under the microscope.
12. Touch up bridges and dry joints with the C210 iron (CH1/CH2) and flux.
13. Clean flux residue with IPA.
14. Final inspection for bridges, cold joints and tombstoned parts. Then run the
    pre-power checks in §10.3.

---

## 9. SMD Rework Sequence

1. Preheat the board on the hot plate to 150 °C. This reduces thermal shock and
   speeds removal.
2. Choose a nozzle matched to the part (§6.4).
3. Recall AirNova CH1 (small parts) or CH2 (multi-pin ICs), or use curve mode
   (§6.5) for QFN, QFP and shields.
4. Flux the part.
5. Heat evenly in a slow circle; do not dwell on one side.
6. Lift the part with ESD tweezers once the solder flows. Never force it: a part
   that resists is not fully molten.
7. Clean the pads with braid and the C245 iron (CH1, 4.6KL tip) for multi-pad
   areas, or the C210 for small pads. Flux the braid first.
8. Clean the pads with IPA.
9. Inspect the pads under the microscope for lifted pads and bridges.
10. Apply fresh paste or flux.
11. Place the new part and check its orientation.
12. Reflow with hot air or the hot plate.
13. Inspect the joints under the microscope.
14. Clean flux residue with IPA.

---

## 10. Bench Power Supplies and Smoke Test

The presets below are for my bench and the stated device class. Verify the target voltage, polarity and expected current before enabling the output. The secondary supply can exceed the scope of a low-voltage hobby setup. Use the supply manual and the equipment’s service procedure if that is relevant.

### 10.1 Wanptek APS3010H 30 V / 10 A (primary bench supply)

**Wanptek APS3010H.** Programmable switching
supply, 0–30 V, 0–10 A, 300 W, three memories (M1–M3).
It has a USB fast-charge port (18 W) and a PC interface.

| Action | How (APS model) |
|---|---|
| Set voltage | Turn the VOLTAGE encoder; press it to move the digit. The setting is saved 3 s after the display stops flashing |
| Set current limit | Turn the CURRENT encoder the same way. The display shows the setting while it flashes, so no output short is needed |
| Output on/off | OUTPUT button. Set and check the values with the output off |
| Save to memory | Long-press M1, M2 or M3: stores the set voltage and current |
| Recall memory | Short-press M1, M2 or M3 |
| Short-circuit protection (OCP) | OCP button toggles it (indicator lit = on). On a short the output shuts off and alarms; OUTPUT clears the alarm with the output off |
| CV / CC | The CV lamp means constant voltage; the CC lamp means it is current-limiting |

**Memory presets (smoke-test starting points):**

| Memory | Voltage | Current limit | Use |
|---|---|---|---|
| M1 | 3.30 V | 0.10 A | First power-up of 3.3 V logic boards |
| M2 | 5.00 V | 0.20 A | First power-up of 5 V boards and USB-powered modules |
| M3 | 12.00 V | 0.20 A | First power-up of 12 V and automotive boards |

Raise the current limit by hand once quiescent draw looks normal. Do not save
working limits over the smoke-test memories.

**Working ranges:**

| Use case | Voltage | Current limit |
|---|---|---|
| 5 V logic / microcontrollers | 5.0 V | 0.5–1 A |
| 12 V automotive simulation | 12.0–14.4 V | 1–3 A |
| LED strip testing | 12.0 V or 24.0 V | Load dependent, up to 10 A |
| Load tests above 3 A (e.g. the 12 V 3 A dimmer) | Target V | Load + about 10 %, with heavy leads |

**Notes:**

- Ground the chassis through the power cord (manual requirement). It reduces
  leakage and output noise.
- With the supply unplugged, check that any manual mains selector matches the local supply voltage before powering up after a move.
- Above 3 A use the EDGELEC 14 AWG banana-to-clip leads, not the thin jumper set.
- Use a chemistry-appropriate charger for batteries.

### 10.2 SPS-12003N 0–120 V / 3 A (secondary)

I keep it for a second rail. The 4-digit display has no memories. Use the manual’s procedure to set and verify its current limit before connecting the load. The short-lead setting method is unconfirmed for this unit. Confirm the outputs’ reference and isolation before joining rails.

### 10.3 Smoke-Test Protocol (any new or repaired board)

1. **Unpowered:** check resistance between each rail and GND with the OWON.
   - Use REL with the leads shorted first.
   - My bench notes use about 10 Ω on a logic rail as a cue to investigate and about 1 Ω as a stronger cue. Check against the board design and a known-good board where possible.
   - Large capacitance on a rail makes the reading climb at first; wait for it to
     settle.
2. Check diode-mode readings across each rail (red on GND, black on the rail).
   They should be similar to a known-good board if one is available.
3. Recall the matching smoke-test memory (M1–M3) and connect with the output off.
4. Turn the output on and watch the current. If the supply limits or the current is higher than the design predicts, switch off and check the cause.
5. If draw is normal, check rail voltages with the OWON, then raise the current limit
   in steps.
6. Run the thermal camera over the board for the first minute (§12.7).

---

## 11. Microscope — Andonstar AD249S-M

**Setup:**

- Mounted on the Isaac Technologies IC-IS3 articulating arm with a custom
  3D-printed adapter (Fusion 360). The 342 mm pillar clears the PCB holder.
- Set the 76 mm focusing rack first, then fine-position with the arm.
- Use HDMI to a monitor for long inspections; the 10.1" screen is fine for quick
  checks.

**Use cases:** joint inspection after reflow, placement checks before reflow,
centring the hot air nozzle, and pad condition before and after desoldering.

**Operating notes:**

- Find the target at low zoom, then increase.
- Set the lighting before zooming; the onboard LEDs wash out at close range on high
  zoom.
- Working distance shrinks as zoom increases. Leave room for the AirNova nozzle
  (minimum 2 mm from the work) during live rework.
- A 32 GB card is fitted for stills or video of inspection records.

---

## 12. Test Instruments

### 12.0 Which Instrument for Which Job

| Question | Instrument |
|---|---|
| Rail voltages, precise DC, small currents, logging | OWON XDM1241 |
| Live graph or long log of a reading on the laptop | OWON XDM1241 + RustyMeter (§12.1) |
| Portable and automotive measurements | AstroAI WH5000A and suitable leads. Fixed mains wiring and breaker identification use their own qualified electrical work procedure. |
| Loose SMD passive value or ESR | LCR-ST1 tweezers |
| Unknown transistor, MOSFET, diode, zener, SCR; pinout; hFE; Vth | LCR-P1 |
| Leaded capacitor ESR | LCR-P1 (or LCR-ST1) |
| USB charger, cable or PD question | FNB58 |
| AA/AAA/18650/21700 cell health or capacity | ISDT C4 EVO (Analyse) |
| Finding a short or hot part | Thermal Master P3 + Wanptek injection (§14.1) |
| Digital signals, UART, I²C, SPI | Logic analyzer, UART cable (§12.8) |
| Phone charging-port faults | QIANLI iBridge A3 |
| Waveforms, ripple, PWM edges, timing, a test signal | [Hanmatek HO52S scope and generator (§12.9)](#129-hanmatek-ho52s--handheld-oscilloscope-meter-and-generator) |

### 12.1 OWON XDM1241 — Bench Multimeter

4½-digit (55,000 count) true-RMS meter with a 4400 mAh battery, charged over USB-C
(5 V 2 A). Measures DCV, ACV, DCI, ACI, resistance, continuity, diode,
capacitance, frequency/period and temperature (K type and PT100). It also has
dual display, Max/Min, REL, dB and 1000-point recording.

**Limits — know these before connecting:**

| Input | Limit |
|---|---|
| V/Ω to COM | 1000 V DC / 750 V AC. Rated CAT I 1000 V, CAT II 600 V: no breaker-panel or CAT III work |
| mA terminal | 600 mA (fused) |
| 10 A terminal | 10 A. Above 7 A continuous: 30 s on, 30 s off |
| AC bandwidth | 1 kHz for V and A. PWM and switching ripple read wrong; use a scope |
| Frequency | 10 Hz–60 MHz. Needs at least 1 V up to 10 MHz and at least 3 V above |

**Recommended setup** (factory defaults in brackets):

| Setting | Set to | Why |
|---|---|---|
| Continuity beeper | On [Off] | Factory default is silent |
| Continuity threshold | 10 Ω ⚠️ [50 Ω] | 50 Ω beeps on low-value resistors and inductors; 10 Ω is a cleaner "connected" |
| Speed | Low for accuracy [Low]; Mid/High for probing changing signals | Low gives the 5½-digit DC resolution |
| Diode beeper | On | Beeps below 0.7 V |
| Temperature load | KITS90 [KITS90] | Matches the BlueStars Type K probe |
| Auto power-off (APO) | 1.0 h ⚠️ | Battery model; Off when logging |
| Clock | Set it | Record timestamps |

**Tips:**

- Leave it on for 30 minutes before trusting the last digit (spec warm-up).
- **Low ohms:** short the leads and press REL first. Without REL, add 0.2 Ω of lead
  error. Use the MECHANIC G-P01 Pro or Pomona minigrabbers for repeatable contact,
  and the RELIFE RL-024P needle tips on fine SMD pads.
- **Current:** move the red lead to the mA or 10 A jack before selecting DCI, and
  back to V/Ω afterwards. A lead left in an A jack is a dead short across whatever
  you probe next.
- **Dual display:** DCV + DCI with the meter in series shows voltage and draw
  together during bring-up.
- **Max/Min:** catches sag on a rail when a load or motor starts.
- **Auto record:** up to 1000 points at 15 ms–9999 s intervals. Good for
  battery-discharge curves, thermal soaks with the thermocouple, and
  drift-overnight checks. Export over USB.
- **Capacitance:** ranges start at 50 nF. Use the LCR-ST1 or LCR-P1 for pF and
  small nF parts. Short electrolytics before measuring (manual).
- **Diode mode:** tests up to 3 V. Blue and white LEDs (about 2.8–3.3 V) may read
  "Open"; use the LCR-P1 (to 4.5 V).
- **Ripple:** on a DC rail, AC mode shows the AC component only, below 1 kHz. It
  is useful for mains-frequency hum, not switcher ripple.

**PC connection with RustyMeter:**

I use the RustyMeter application. It runs the meter from the laptop: it switches modes, ranges and
speed, graphs recent samples, and records to CSV, XLSX or JSON. That removes the
meter's own 1000-point record limit, because the laptop does the logging.

1. Connect the meter's rear communication port to the laptop with USB. The USB-C
   port next to it is for charging ⚠️ (manual rear-panel figure; confirm which
   port enumerates as a COM port).
2. If Windows shows no new COM port, install the CH340 serial driver, from OWON's
   software package or the WCH website (RustyMeter README).
3. Leave the meter's serial settings at factory default: 115200 baud, no parity,
   1 stop bit (Utility → Next). RustyMeter cannot change them yet.
4. Start `rusty_meter-x86_64-pc-windows-msvc.exe`, pick the meter's COM port and
   connect.
5. Set the meter's APO (auto power-off) to Off for long logs, and keep it on the
   charger.

Limits: the meter samples at 65 readings/s at most, so RustyMeter cannot show
waveforms; use a scope for those. Math modes (Max/Min, dB, REL) are not driven
from the app yet. Good uses are battery-discharge curves, warm-up drift,
thermocouple temperature logs (§6.6) and current draw during bring-up.

### 12.2 AstroAI WH5000A — Field / CAT III Meter

6000 count, CAT III. Keep it for portable checks, the car, and the CMTOOL automotive test
kit. The OWON is the bench meter.

### 12.3 FNIRSI LCR-ST1 Smart Tweezer

**When to reach for it:**

- Check SMD values before soldering; catches wrong reel pulls.
- Identify unmarked parts from bulk stock.
- Confirm 0402 resistor values too small to read.
- ESR on capacitors: high ESR means a degraded cap.

**Reading interpretation:**

- Resistance: flag it if a precision part is more than 5 % off.
- Capacitance: ceramics are commonly ±20 %; flag only gross outliers.
- ESR: mainly for electrolytics and larger caps. Compare with the expected value
  for capacitance, voltage and type. For small MLCC bypass caps, capacitance and
  gross failure matter more.
- Inductance: tells ferrite beads from resistors in bulk.

**Notes:** squeeze the tips firmly and squarely on both pads. Measure out of
circuit, because parallel paths corrupt readings. Check that it auto-selected the
right mode (R/L/C).

### 12.4 FNIRSI LCR-P1 Transistor / Component Tester

Auto-identifies the part type and pin order on a ZIF socket. Two-pin parts go in
any two of holes 1-2-3; three-pin parts go in 1, 2 and 3. Lock the lever, then
press TEST.

| Part | Range | Shows |
|---|---|---|
| BJT | β 10–600 | hFE, Vbe, Ic/Ie, Iceo/Ices, protection-diode Vf, pinout |
| MOSFET | — | Gate threshold Vt, gate capacitance Cg, Rds, body-diode Vf, pinout |
| JFET / IGBT | — | Id at Vgs, Cg, protection-diode Vf |
| SCR / triac | Turn-on < 5 V, trigger < 6 mA | Gate voltage |
| Diode | Vf < 4.5 V | Vf, junction capacitance, reverse leakage |
| Zener (K-A-A socket, Zener key) | 0.01–32 V | Reverse breakdown voltage |
| Capacitor | 25 pF–100 mF | C, Vloss, ESR |
| Resistor | 0.01 Ω–50 MΩ | R |
| Inductor | 10 µH–1000 µH | L, DCR |
| Battery | 0.1–4.5 V | Voltage, polarity |
| IR remote | NEC protocol | User and data codes, waveform (lever up) |

**Rules (from the manual):**

- Discharge capacitors first. The tester flashes a charged cap on insertion as a
  last-resort protection, not a method.
- Never insert a battery into the 1-2-3 socket. It conducts when the unit is not
  measuring.
- Out-of-range parts may be misidentified. A "Unknown / damaged" result on a part
  in range is a strong fail sign.
- Out of circuit only.
- Firmware update: power off, hold Zener then TEST, connect USB-C, and use the
  maker's updater.

**What to look for:**

- MOSFET Vt within the datasheet's Vgs(th) range; Rds that is low at the tester's
  gate drive (logic-level parts show lower Rds than standard parts here). A
  shorted MOSFET shows as a resistor or diode.
- BJT hFE in the datasheet range; Iceo near zero. Leakage in µA on a small-signal
  part is a fail.
- Electrolytic Vloss under about 5 % and ESR near datasheet values ⚠️; high Vloss
  or ESR means replace.

### 12.5 FNIRSI FNB58 USB Tester

4–28 V, 0–7 A, 0–120 W on USB-A, USB-C and Micro-USB. Shows voltage, current,
power, capacity and energy (10 groups), and plots curves and ripple (4 Msps).

| Job | How |
|---|---|
| Device draw or charger output | Charger → FNB58 input; device on the matching output; Concise page |
| Charger protocol check | Application → Fast Charge → Automatic detection. Nothing may be connected on the output side during the test |
| Trigger a fixed PD/QC voltage (e.g. 12 V for a bench test) | Fast Charge → PD/QC trigger with the PD switch ON. Never with a device that cannot take the voltage on the output |
| Cable quality | Toolbox → Cable resistance; follow the prompts. Under about 0.3 Ω for a good 3 A cable ⚠️; higher means voltage drop and slow charging |
| E-marker (5 A / 240 W cable?) | Toolbox → USB-C E-Marker |
| Power-bank / battery capacity | Statistics while discharging into a load; compare mAh with the rating |
| Ripple on a USB supply | Waveform page, ripple mode |

**Rules:** keep the input at 28 V or less and the PC port at 16 V or less. Use only
one input/output pair at a time. Turn the PD switch back to OFF after PD
functions.

### 12.6 ISDT C4 EVO — Charger and Battery Tester

Charges, discharges, stores, cycles, analyses, activates and destroys NiMH, NiZn,
Li-ion, LiHv and LiFe cells from AAA to 26700 (four slots). It measures internal
resistance (IR) 10 s into a charge.

| Chemistry | Nominal | Full | Storage | Discharge cut-off |
|---|---|---|---|---|
| NiMH | 1.20 V | 1.65 V | — | 0.90 V |
| NiZn | 1.50 V | 1.90 V | — | 1.30 V |
| Li-ion | 3.70 V | 4.20 V | 3.70 V | 3.10 V |
| LiHv | 3.80 V | 4.35 V | 3.80 V | 3.30 V |
| LiFe | 3.30 V | 3.65 V | 3.20 V | 2.90 V |

**Testing a cell:**

1. Insert it. If the chemistry is wrong, override it within 5 s using ▲/▼; NiZn and
   LiHv must be selected manually.
2. For an identified, intact rechargeable cell, select **Analyse** for capacity (charge → discharge → charge). Set the charge and discharge currents from the cell manufacturer’s limits. Skip a cell whose chemistry or applicable limits cannot be confirmed.
3. Read the IR (charging page) and the delivered mAh.

**What to look for (rough guide ⚠️):**

- Capacity under 80 % of rating: worn. Under 60 %: retire it.
- 18650 Li-ion IR: under about 60 mΩ is good, over about 150 mΩ is tired. NiMH AA:
  under about 50 mΩ is good. IR reads higher at low charge current, so compare cells
  at the same current.
- Matched packs: within about 5 % capacity and similar IR.
- Use the manufacturer’s storage instructions for the cell. Set aside an abnormal or damaged cell for appropriate recycling rather than attempting recovery or using the charger to destroy it.
- Never charge a cell with a torn wrap, dents or swelling.

### 12.7 Thermal Master P3 Thermal Camera

512 × 384 on a phone.

- Bring-up: sweep the board in the first minute after power-on (§10.3). A part
  that heats faster than its neighbours is the first suspect.
- Load testing: log the MOSFET or regulator temperature with ambient. Set
  emissivity about 0.95 and put Kapton or matte tape on shiny metal tabs ⚠️.
- Spot size matters: a small part far from the lens reads low. Get close.

### 12.8 Logic Analyzer and UART Cable

- **Lonely Binary 8-channel 24 MHz logic analyzer:** use PulseView/sigrok ⚠️.
  Sample at least 4× the bus speed (e.g. 4 MHz or more for 1 MHz SPI). Connect GND
  first. Inputs are for 3.3 V/5 V logic only ⚠️ (confirm the input rating before
  connecting 12 V).
- **DSD TECH SH-U09C5 FTDI UART cable:** set its 3.3 V/5 V jumper to match the
  target before connecting. Wire TX→RX and RX→TX with GND common. Do not connect
  its VCC to a board that already has power.

### 12.9 Hanmatek HO52S — Handheld Oscilloscope, Meter and Generator

I ordered this on December 17, 2026 and it arrived on December 20. It is a rebadged OWON and reports itself over USB as an **HDS252S**. It has two channels, 50 MHz bandwidth and a 4000 mAh battery, and it samples at 250 MSa/s with one channel on or 125 MSa/s with two. It came with two 10X probes, a BNC-to-alligator lead, meter leads and a probe trim tool.

I'm still learning it. The table below is what I have checked myself. Everything after it that is marked *Reference* comes from the maker's manual or common practice, and I haven't worked through all of it on a real job yet.

#### What I have checked

| Check | Result | Date |
|---|---|---|
| PC link (DS Wave) | Connects and fetches a waveform. It needed the libusb driver from the supplied CD. | Dec 20 |
| CH2 probe compensation | 1000 Hz, 50% duty, square corners, 3.13 Vpp (the manual gives 3.3 Vpp typical) | Dec 20 |
| CH1 probe compensation | 3.12 Vpp, within 0.3% of CH2 | Dec 20 |
| Generator into CH1, 1 kHz, 1 Vpp, High Z | Sine 984 mV, square 1000 mV, 50% duty. Ramp, pulse and one arbitrary shape also displayed. | Dec 20 |
| Ground springs | Fit both supplied probes | Dec 20 |
| Scope DC reading | 3.02 V against 2.986 V on the XDM1241, so +1.1%. The specification is 3%. | Dec 21 |
| Its meter, DC volts | 2.985 V against 2.986 V on the XDM1241 | Dec 21 |
| Banana adapter posts | Red is the centre pin (signal) and black is the shell (ground) | Dec 21 |
| Grounds | The generator, CH1 and CH2 shells are all connected together | Dec 21 |
| 0 to 3.3 V square wave | **Not possible.** At 3.3 Vpp the offset stops at 0.85 V. With no offset the output read ±1.72 V. | Dec 21 |

**Not done yet:** meter resistance and continuity against the XDM1241, and the automatic correction after warm-up.

#### Limits to know before connecting

*Reference: the maker's manual, except where the table above covers it.*

| Item | Limit |
|---|---|
| Scope inputs | 400 V maximum (DC plus AC peak). At 1X the full voltage reaches the input. |
| Channel grounds | **Not isolated.** Both probe ground clips are joined inside the scope. Clip them to the same point, which is the circuit's 0 V. |
| Mains | Don't measure the mains side of anything while the scope runs from its adapter or is connected by USB to a mains-powered laptop. I keep mine to low-voltage DC work. |
| USB to a laptop | The ground clips are then tied to the laptop's ground, and possibly to earth through its charger |
| 1X probe setting | Bandwidth drops to 5 MHz. Use 10X unless the signal is tiny. |
| Meter | 1000 V DC or 750 V AC. The mA input has a self-resetting 400 mA fuse and the 10 A input has a fast fuse. The lead rule in [§12.1](#121-owon-xdm1241--bench-multimeter) applies here too. |
| Generator | 0.01 to 2.5 Vpp into 50 Ω. Sine to 25 MHz, ramp to 1 MHz, other shapes to 5 MHz. |
| Generator offset | ±(2.5 V − half the peak-to-peak voltage) |

#### First setup

1. **Match the probe settings.** Set the switch on the probe and the channel's probe menu (CH1 or CH2 key, then F3) to the same value, normally 10X. If they differ, every reading is wrong by 10 times.
2. **Compensate each probe on its own channel.** Put the tip on the square terminal on the side panel and the ground clip on the round one. Press Auto. Trim the probe until the corners of the 1 kHz wave are square.
3. **Run the automatic correction.** *Reference:* disconnect all probes and leads, let the scope warm up for 30 minutes, then use System → F4 → F3 on the scope screen. Repeat if the room temperature changes by 5 °C or more.

#### Before every measurement

*Reference.*

1. Check that the probe switch and the channel menu match.
2. Pick one ground, the circuit's own 0 V. Never clip a ground lead to a switching node, a high-side node or anything connected to mains.
3. Connect ground first, then the tip. Keep your fingers behind the probe's safety ring.

#### Look at a signal

*Reference.*

1. Connect the probe and press Auto.
2. Set volts per division so the wave fills about 4 to 6 divisions, and time per division so 2 or 3 cycles show.
3. Trigger on the channel you are using, with the level near the middle of the signal. Use Auto for a steady signal and Normal for one that comes and goes.
4. Press Measure → F1 → Add for readouts such as frequency, Vpp, max, min and mean. F2 gives cursors.
5. Press Run/Stop to freeze the screen before reading or saving.

#### Supply ripple

*Reference. I haven't measured ripple with this scope yet.*

1. Use the probe at **1X** for ripple under about 0.5 Vpp. At 10X the smallest scale is 100 mV per division.
2. Take off the hook tip and ground lead, and push a ground spring onto the probe.
3. Set AC coupling and turn on the 20 MHz bandwidth limit.
4. Put the tip on the output capacitor's + pad and the spring on its − pad.
5. Show several switching cycles and read Vpp.
6. Touch the tip and spring to the same ground pad. Whatever still shows is noise picked up by the probe and not ripple.

For the switching node itself, use 10X, DC coupling and full bandwidth.

#### PWM and logic edges

*Reference.*

1. Use 10X, DC coupling and full bandwidth. The ground lead is fine for frequency and duty. Use the spring to see the shape of an edge.
2. Trigger on the edge, Normal type, at half the logic swing. That is about 1.65 V for 3.3 V logic.
3. There is no automatic duty readout. Measure the high time and the period with the time cursors, then divide.
4. The scope's own rise time is about 7 ns, so edges faster than about 20 ns look slower than they are.
5. To read what is on a UART, I²C or SPI line, use the [logic analyzer](#128-logic-analyzer-and-uart-cable). The scope is for levels, edges and ringing.

#### One-off events

*Reference. This suits power-up, a switch bouncing or a glitch.*

1. Set volts and time per division for the event you expect. Auto can't catch a single event.
2. Choose the Single trigger, then the edge and level.
3. Wait for Ready, then make the event happen. The scope captures it and stops.
4. Turn on Peak detection in the HOR menu if you are looking for a narrow glitch over a long time.
5. Save before pressing Run again.

#### Two channels

*Reference.* Clip both grounds to the same point. The sample rate halves to 125 MSa/s and the record drops from 8K to 4K. Trigger on the channel with the cleaner edge. Useful pairs are a regulator's input and output, or a microcontroller pin and the MOSFET gate it drives.

#### Use the generator

1. Press Mode for the generator screen. The top left shows ON or OFF, and Run/Stop changes it.
2. **Set the load first.** Press System while the generator screen is showing. Use High Z for the scope or any high-impedance input. Left at 50 Ω, the scope reads about double the set amplitude.
3. Choose the shape with F1. Select a value with F3 or F4, move between digits with left and right, and change a digit with up and down.
4. Connect through the BNC-to-alligator lead or the banana adapter. *Reference:* never connect the output to anything that drives a voltage back into it.
5. **Check the high and low levels on CH1 before connecting to a logic input.** With the offset at 0 the output swings below 0 V, which can damage a logic input. For a 3.3 V logic signal I would use a microcontroller pin. By the manual's limit, 0 to 2.5 V should be the tallest square wave that starts at 0 V ⚠️. I haven't tested that.

#### Leads and accessories

| Item | Use | Channel menu |
|---|---|---|
| Supplied 10X probes, 2 | General use | Same as the probe switch |
| [LICHIFIT ground springs](https://www.amazon.ca/dp/B0B7B6K2KW) | Ripple and fast edges | Same as the probe switch |
| BNC-to-alligator lead | Generator output, or a slow low-voltage signal straight into a channel | 1X |
| [onelinkmore BNC to 4 mm banana adapters](https://www.amazon.ca/dp/B07TC1L8RP) | Generator or scope to minigrabbers and banana leads | 1X |

A lead without a probe has no attenuation, so the full voltage reaches the input. It also rounds and rings fast edges. *Reference:* use a probe above about 1 MHz.

#### Meter mode

*Reference.* Black goes in COM. Red goes in V/Ω for volts, resistance, diode, continuity and capacitance, in mA up to 200 mA, and in A up to 10 A. AC readings are specified for 40 to 1000 Hz only. I use the XDM1241 as the reference meter on the bench and keep this one for portable use.

#### Connect it to a PC

1. Install DS Wave from the supplied CD. I used version 1.2.11.1.
2. Set USB to **HID** on the scope (System → F4 → USB). MSC makes it a USB drive for saved files instead.
3. If DS Wave doesn't connect, install the libusb driver from `Driver` on the CD, unplug and replug the scope, and restart DS Wave. The indicator at the bottom right turns green when it connects.
4. Use Get Data to fetch what is on the scope. It isn't a live view. The Data Table exports the voltages as text.
5. Don't load OWON firmware. Hanmatek runs its own version, and there are reports of scopes that no longer start afterwards.

#### Troubleshooting

*Reference: the maker's manual.*

| Symptom | Check |
|---|---|
| Won't turn on, even on the adapter | Charge it for about 15 minutes while off, then try again |
| Turns off a few seconds after starting | The battery is flat |
| Readings 10 times too high or low | The probe switch and channel menu don't match |
| The wave won't stay still | The trigger is on the other channel, or its level is outside the wave |
| Nothing shows after Run/Stop | The trigger is Normal or Single with its level off the wave. Centre the level or press Auto. |

#### Battery and care

*Reference.* A full charge takes up to 4.5 hours with the scope off and gives about 4 hours of use. Charge it between 0 and 40 °C and store it charged. Clean it with a damp cloth and keep IPA and flux remover off the case and probes. The manual suggests a calibration check every year. I plan to compare it with the XDM1241 in December 2027.

---

## 13. Component Testing Quick Reference

Always measure out of circuit when the in-circuit reading is unclear, because
parallel parts pull readings down. In circuit, power off and discharge first.

| Part | Tool and mode | Good looks like | Bad looks like |
|---|---|---|---|
| Resistor | OWON Ω (REL zeroed); LCR-ST1 for SMD | Within tolerance of the code (§16) | Open, far high (burnt film), or reads 0 |
| Fuse, switch, cable, connector, trace | OWON continuity | Beeps; under about 0.5 Ω after REL | Open; or a high, changing reading (a cracked joint when flexed) |
| Ceramic capacitor (MLCC) | LCR-ST1/LCR-P1 C; OWON Ω for shorts | Value within about ±20 %; infinite Ω | Reads a few Ω (cracked or shorted, often from board flex); no capacitance |
| Electrolytic capacitor | LCR-P1 C + ESR + Vloss | Within rating; low ESR; Vloss under about 5 % ⚠️ | Bulged top, leaking, high ESR, high Vloss, low C |
| Tantalum capacitor | LCR-P1; OWON Ω | As electrolytic | Short or low Ω: a common failure that can burn |
| Inductor / ferrite bead | LCR-ST1 L; OWON Ω | Low DCR; L near the marked value | Open; L far off (cracked core) |
| Silicon diode | OWON diode | 0.5–0.7 V forward; Open reverse | 0 V both ways (short); Open both ways |
| Schottky diode | OWON diode | 0.15–0.45 V forward; may show slight reverse leakage | Short, or high reverse leakage (LCR-P1 shows leakage) |
| LED | LCR-P1 (to 4.5 V); OWON diode for red/green | Red about 1.6–2.0 V, green 1.9–2.4 V, blue/white 2.7–3.3 V; may glow faintly | No Vf, or short |
| Zener | LCR-P1 K-A-A socket | Breakdown within about 5 % of the rating | Short, or wrong breakdown voltage |
| BJT (NPN/PNP) | LCR-P1; or OWON diode with [the six-reading test](electronics-transistor-diode-tests.md) | Two diode junctions (B–E, B–C) about 0.6–0.7 V; C–E open both ways; hFE in range | C–E short; one junction open |
| MOSFET | LCR-P1; or OWON diode | Body diode about 0.4–0.8 V S→D (N-ch); G isolated from everything; Vt in datasheet range | G–S or G–D conducts; D–S short both ways |
| Voltage regulator (in circuit, powered) | OWON DCV | Output at the rating ±2–5 %; input at or above output + dropout | Output equals input (shorted pass element), or 0 with input present |
| Crystal | Running board: OWON Hz on the output pin ⚠️ (probe loading can stop it); otherwise swap it | Frequency at the marking | No oscillation (also check the load caps) |
| Battery cell | C4 EVO Analyse; LCR-P1 battery mode for quick V/polarity | See §12.6 | See §12.6 |
| USB cable | FNB58 cable resistance | See §12.5 | High resistance; no E-marker on a "5 A" cable |

---

## 14. Fault-Finding Techniques

### 14.1 Finding a Short on a Rail

1. With the board unpowered, zero the leads and compare the rail-to-return resistance against the schematic or a matching working board. A persistent low reading is a reason to trace further.
2. Isolate the rail from other supplies and check for backfeed paths before applying any controlled test voltage.
3. Choose the voltage and current limits for the rail, traces and attached parts. Start with the lowest useful settings. Skip injection if the limits or circuit path cannot be established.
4. Use a thermal camera to locate heating. Stop on unexpected current or heating.
5. If needed, compare millivolt readings at several points on the same rail to narrow the location. Keep solvents off the powered board.

### 14.2 Dead Board Triage Order

1. Look: microscope over the whole board for burnt parts, bulged caps, cracks,
   bridges and corrosion.
2. Unpowered rail resistances (§10.3 step 1).
3. Powered with the smoke-test current limit: input voltage, then each regulator
   output.
4. Thermal sweep.
5. Then component-level tests (§13).

---

## 15. Flux, Cleanup and Consumables Practice

### 15.1 Flux — Right Tool for Right Job

| Scenario | Tool |
|---|---|
| SMD rework (0805, SOIC) | MG Chemicals 8342 flux syringe, or Amaoe M53 tack flux |
| Single cold-joint touch-up | Flux pen (if acquired) or a dot of tack flux |
| Through-hole, wire connections | Rosin-core solder wire (flux included) |
| Multi-component reflow pass | Solder paste syringe |
| Pre-rework pad preparation | MG Chemicals 8342 |
| Desoldering braid | MG Chemicals 8342 applied to the braid first |
| Hot air or curve-mode IC removal | Generous tack flux (no-clean) around the part |

MG Chemicals 8342 is RA rosin flux. Clean residue with 99 % IPA, especially on
boards that stay powered, see humidity, or go in vehicles.

### 15.2 IPA Flux Cleanup Protocol

1. Put one drop of 99 % IPA from the dropper bottle on a cotton swab, or use the
   pig-hair brush for stubborn residue.
2. Let the board cool and disconnect power before cleaning. Use a solvent compatible with the board and flux.
3. Let it evaporate fully before powering the board.
4. Keep IPA away from hot surfaces, sparks and energized circuits.

### 15.3 Dispensing Needle Gauge Selection

Variety pack on hand: 144 blunt dispensing tips, 0.5", 12 gauges (14–27 ga, not
all-inclusive). This table is a starting recommendation, not yet confirmed on this
bench ⚠️.

| Gauge | ID (approx.) | Material | Use case |
|---|---|---|---|
| 18 ga | 0.84 mm | Paste or flux | Large joints, bulk dispensing, THT pad prep; flux pad/braid prep |
| 20 ga | 0.60 mm | Paste or flux | General 0805/SOIC; the main size for typical work |
| 22 ga | 0.41 mm | Paste or flux | 0603/SOT-23, tighter-pitch ICs; precise flux dots on dense boards |
| 25 ga | 0.25 mm | Paste | Fine-pitch QFN, 0402 paste placement |
| 14–16 ga | — | — | Too large for paste or flux at typical pad sizes; better for adhesives or potting |

**Validation protocol:**

1. Run a few sessions with 18, 20 and 22 ga on paste and flux, on typical
   0805/SOT-23/SOIC joints.
2. Standardize on 1–2 confirmed sizes per material.
3. Once a size is confirmed, buy paste tips in bulk and stop drawing from the
   variety pack.
4. Keep a small dedicated set of flux tips per the reuse rule below.

**Disposable vs reusable:**

- **Solder paste tips are always single-use.** Paste drying at the tip clogs or
  contaminates the next dispense. Discard after each session.
- **Flux tips (MG Chemicals 8342) are reusable if flushed with IPA** right after
  each session, before capping. Cap them with the blue syringe caps or silicone
  needle caps. An unflushed tip is disposable.

### 15.4 Solder Wire vs Paste

- **Solder wire:** through-hole, wire connections, single SMD joints by hand.
- **Solder paste:** multi-pad SMD parts. Apply to pads, place the part, reflow with
  hot air or the hot plate. Faster for grouped 0805s, SOICs and QFNs.

### 15.5 IC Debonding Brush Kit — Steel Brush vs Pig-Hair Brush

**Steel wire brush: heat-only, targeted use.**

- It is not a general cleaning tool. IPA does not soften the epoxy or underfill
  glue it is meant for; only heat does.
- Use it only while heating the target with hot air. Use it to break a
  heat-softened glue bond under a glued IC or shield before lifting it, or to
  sweep molten solder into an even layer on a bare pad before reballing.
- Apply it directly to the heated pad or joint being reworked. Never use it cold,
  and never drag it across untouched pads or traces: it scratches soldermask and
  can lift fine pads.
- It is mainly a phone and laptop-motherboard tool, rarely needed for this bench's
  own THT/SMD work.

**Pig-hair brush: general cleanup.**

- Use dry or with compatible IPA on a cooled, unpowered board. Let the cleaner evaporate before restoring power.
- Use it when a swab or acid brush cannot shift stubborn residue.
- Anti-static and non-abrasive; the default for routine post-solder cleanup.

---

## 16. Common SMD Component Markings

**Resistors (0402/0805):**

- 3-digit code: two value digits and a multiplier (103 = 10 kΩ, 472 = 4.7 kΩ).
- 4-digit code: three value digits and a multiplier (1002 = 10 kΩ).
- R marks the decimal point (4R7 = 4.7 Ω).
- EIA-96 (two digits + letter, 1 % parts, e.g. 01C = 10 kΩ): look up the code table.

**Capacitors:**

- Often unmarked at 0402/0805; check with the LCR-ST1.
- pF values: 3-digit code, same scheme as resistors where marked.

**Transistors / SOT-23:**

- Marked with a short code; cross-reference an SOT-23 marking database, then
  confirm on the LCR-P1.
- Common: 1A = MMBT3904, 2A = MMBT3906, J3 = MMBT2222A.
