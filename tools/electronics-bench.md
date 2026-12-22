# Electronics bench tools and consumables

**Last updated:** December 22, 2026. Added the small screwdrivers, headband magnifier, label maker and air duster.

This is the equipment and the consumables on my electronics bench. See the [bench procedures](../bench/electronics-bench-reference.md) for settings, operating notes and checks. My projects list the individual components they use.

[All workshop tools](README.md)

## Index

- [Soldering stations](#soldering-stations)
- [Soldering stand and tip cleaning](#soldering-stand-and-tip-cleaning)
- [Hot air rework](#hot-air-rework)
- [Hot plate](#hot-plate)
- [Inspection and measurement](#inspection-and-measurement)
- [Power](#power)
- [Battery charging and welding](#battery-charging-and-welding)
- [Desoldering](#desoldering)
- [Fume extraction](#fume-extraction)
- [Bench and work holding](#bench-and-work-holding)
- [Hand tools](#hand-tools)
- [Test leads and probes](#test-leads-and-probes)
- [Solder, paste and flux](#solder-paste-and-flux)
- [Cleaning supplies](#cleaning-supplies)
- [Stencils, tape and coating](#stencils-tape-and-coating)
- [Wiring and connections](#wiring-and-connections)
- [Component storage](#component-storage)
- [Practice kits](#practice-kits)
- [What isn't confirmed](#what-isnt-confirmed)

## Soldering stations

**AIFEN A902 Dual Soldering Station**. Two channels (A/B), 100–450 °C, 350 W, three memories per channel.
Takes JBC-style C115 / C210 / C245 / C470 cartridges (heater and tip in one).

- Three handles (confirmed December 11, 2026): **C245** on the left channel, **C210** on the
  right channel, and a separate **C115** handle that swaps onto the right channel.
- Tips on hand: C245-IL, C245-SIL, C245-4.6KL; C210-I, C210-IS, C210-2.5K;
  C115-K, C115-I, C115-SI. Some came with the station and some from the C245 /
  HS-02A tip kit with metal box.
- Tip storage: HZY TH-525 box and MECHANIC R16 box.
- Hakko FS100-01 tip cleaning paste, 10 g (restoring dull tips only).

Presets, cartridge/tip guide and tip maintenance are in the procedures reference
(§4).

**Backup, stored off the bench (confirmed December 11, 2026): Hakko FX888D-23BY** with T18
tips T18-B (conical 0.5 mm), T18-D16 (chisel 1.6 mm), T18-K (knife) and T18-BR02
(angled R0.2). My purchase list shows two of these stations. I haven't checked whether I still have both.

## Soldering stand and tip cleaning

The TS101 kit was returned and is out of my working set.

Stand: Hakko FH-300 with 599B brass tip cleaner; Hakko 599-029 replacement
cleaning wire, 5 pack.

## Hot air rework

**MECHANIC AirNova 1200W Hot Air Rework Station**. 100–500 °C, airflow 1–160, three memories, three-segment
curve mode, buttons on the handle, and automatic cool-down and sleep in the
cradle. Presets, curve profiles and the nozzle guide are in the procedures
reference (§6).

AirNova nozzles and accessories:

- Supplied with the AirNova (fit): 5, 8, 10 and 12 mm straight round; 14 × 14 mm
  square; 14 × 17 mm rectangle.
- Also on hand: SUGON 45° round nozzles (5, 8 and 10 mm) and an RF4 NO24
  nozzle holder. I have no record of trying the nozzles on the AirNova, so check the fit cold first.
- **Do not fit the AirNova:** MECHANIC 861-series nozzle sleeve set, 850-type 45° 4 mm nozzle, and the YIHUA eight-piece straight nozzle set (3–12 mm).

**Backup, stored off the bench (confirmed December 11, 2026): YIHUA 959D** hot air station
(212–932 °F, 3 memory presets, airflow 1–8).

**SEEKONE Mini Heat Gun**: 350W, 2-temp settings (260 °C / 450 °C). Heat shrink
tubing and light jobs where the AirNova is overkill.

## Hot plate

**TLBZK 350W 110V SMD Preheat/Reflow Hot Plate**: 100 × 100 mm heating surface,
LED microcomputer controlled. Boards larger than 100 × 100 mm are not suitable for
uniform full-board reflow on this plate, but local preheat may still be useful
if the target area fits.

## Inspection and measurement

- **Andonstar AD249S-M**: 10.1" HDMI digital microscope, 2000x, 2160P UHD,
  3 lens, 32G card. Mounted on Isaac Technologies IC-IS3 articulating arm
  pillar clamp stand (76 mm focusing rack, 342 mm vertical pillar) via a
  custom 3D-printed adapter (Fusion 360).
- **OWON XDM1241 bench multimeter**: 4½ digit (55,000 count), true RMS,
  battery (4400 mAh, USB-C), K-type/PT100 temperature input, 1000-point logging,
  CAT I 1000 V / CAT II 600 V. Primary
  bench meter.
  - PC software: RustyMeter (Windows build), for live graphs and CSV/XLSX/JSON logging over USB (CH340 serial driver).
- **AstroAI WH5000A Digital Multimeter**: 6000 count, CAT III rated. Portable meter for field and automotive checks.
  - Proster 24-in-1 multimeter probe/lead kit (bench use).
  - CMTOOL 92-piece automotive circuit test kit (vehicle use).
- **MECHANIC G-P01 Pro gold-plated test leads** and **RELIFE RL-024P fine-point probe tips**, 2 mm / 2.5 mm.
- **FNIRSI LCR-ST1 Smart Tweezer**: LCR/SMD/ESR tester. Primary tool for loose
  SMD component verification.
- **FNIRSI LCR-P1 Transistor / Component Tester**: auto pinout and type for BJT,
  MOSFET, JFET, IGBT, SCR, diode and zener (to 32 V); C with ESR, R, L; IR decode.
- **FNIRSI FNB58 USB Power Meter/Tester**: 4–28 V, 0–7 A; capacity, cable
  resistance, fast-charge protocol detection and trigger, and ripple measurement.
- **Thermal Master P3 thermal camera** (phone, 512 × 384). Short-finding and thermal checks.
- **BlueStars 80BK-A Type K bead thermocouple**: works with the OWON's K-type input
  for hot air, hot plate and load temperature checks (listed under test leads and probes).
- **Lonely Binary 8-channel 24 MHz USB logic analyzer kit**.
- **DSD TECH SH-U09C5 USB-to-TTL UART cable (FTDI, 5 V / 3.3 V)**.
- **QIANLI iBridge A3 phone charging port detector**.
- **AZFUNN headband magnifier**: 1 to 6×, with a light.
- **Hanmatek HO52S handheld oscilloscope, multimeter and generator**. It arrived December 20, 2026. It
  identifies itself over USB as an OWON HDS252S.
  - Scope: two channels, 50 MHz, 250 MSa/s with one channel on or 125 MSa/s with two. The record length
    is 8K points, or 4K with two channels.
  - Meter: 20,000 counts.
  - Generator: up to 25 MHz (sine), 0.01 to 2.5 Vpp into 50 Ω.
  - Power: 4000 mAh battery, charged over USB-C.
  - Limits: the scope inputs take 400 V maximum, and the two channels are **not isolated** from each other.
  - Included: two 10X probes, a BNC to alligator lead, meter leads and a probe trim tool.
  - PC software: DS Wave HOS, from the supplied CD.
  - My first checks and the safe grounding rules are in the
    [HO52S section](../bench/electronics-bench-reference.md#129-hanmatek-ho52s--handheld-oscilloscope-meter-and-generator)
    of the bench procedures.

Usage guides for each are in the procedures reference (§12–§14).

## Power

**Wanptek 30 V / 10 A programmable DC bench supply**: 300 W, three memories
(M1–M3), OCP short-circuit protection, 18 W USB fast-charge port, PC interface.
Model APS3010H (confirmed December 11, 2026). Primary bench supply.

**SPS-12003N DC Bench Power Supply**: 0–120V, 0–3A, 4-digit LED, 5V/2A USB.
Secondary supply for anything above 30 V or a second rail.

Memory presets, current-limit and smoke-test procedures are in the procedures
reference (§10).

## Battery charging and welding

- **Zeee LiPo charging bag**: a charging accessory. Follow the cell and charger instructions.
- **ISDT C4 EVO smart charger / battery analyser**: four slots, AAA to 26700;
  NiMH, NiZn, Li-ion, LiHv, LiFe; charge, discharge, storage, cycle, analyse,
  activate, destroy; internal resistance reading. Cell test guide is
  in the procedures reference (§12.6).
- **AWithZ UK1 9000 W battery spot welder** with foot pedal, listed for 0.1–0.3 mm nickel. Use the maker’s instructions for the welder and the approved cell assembly process.

## Desoldering

- **Engineer SS-02** solder sucker (made in Japan).
- MG Chemicals #3 desoldering braid, 0.100" width, 25 ft, no-clean.

## Fume extraction

**MUIN 3-Stage Filtration Solder Fume Extractor.**

## Bench and work holding

- Spurtar silicone soldering mat: 17.7" × 11.8", heat resistant to 932 °F,
  magnetic.
- Large silicone soldering mat: 60 cm × 35 cm, heat resistant, fireproof
  (grey).
- MMOBIEL adjustable PCB holder: 360° rotation.
- KOTTO helping hands: four-arm, weighted base.
- Magnetic helping hands: dual-head, articulating arms, ultra-grip base.
- Hakko C1390C Omnivise board holder: standalone PCB holding fixture.
- AMAOE M81 synthetic stone work mat.
- MECHANIC MS7 magnetic tray.

## Hand tools

- 11-piece ESD anti-static tweezer set: stainless, curved and straight.
- 5-piece ceramic tweezer set.
- Ceramic-tipped stainless steel tweezer tips: heat-resistant, fine-point.
- Titanium alloy tweezers, ZT and WT shapes.
- MECHANIC Aax-17 tweezers for holding solder wire.
- Tweezer corrector and grindstone, for truing bent or worn tips.
- MaAnt ceramic U-shaped scissors, insulated.
- MECHANIC SW-5S gold-plated needle for dragging solder along fine connector pins.
- Mechanic Master double-ended degumming brush: 130 mm, magnesium-silicon
  alloy handle, screw-mount replaceable heads.
  - Steel-wire end: ultra-fine steel wire, high hardness; degumming/de-tinning,
    use with heat (hot air).
  - Bristle end (pig mane): anti-static, non-destructive; IC pad and chip
    cleaning.
- Mechanic steel debonding brushes, 2, for specialist chip and adhesive rework. See the procedure before using one near pads.
- Aoyue brass wire tip cleaner: no water needed, pen-type.
- 2UUL DA85 CVT Grinder Pro electric grinding pen: USB-C, stepless speed.
- MECHANIC L1 Pro UV curing light, 7 W: UV solder mask and UV glue curing.
- VCELINK automatic wire stripper and cutter: 2-in-1, adjustable.
- Klein Tools 80013 wire stripper / ratcheting crimper kit.
- Hexagonal ferrule crimper: AWG28-5 / 0.08–16 mm².
- Dupont ratchet crimping tool kit: SN-02BM with 1550 pcs 2.54mm Dupont connectors.
- Solsop pass-through RJ45 crimping kit, for Cat5, Cat5e and Cat6 plugs.
- Preciva Mini-Fit Jr crimping tool kit: 12 types 2–10 pin Molex 4.2mm connectors.
- Flush cutter / side cutter: 2-piece, electrical wire, mini.
- GearWrench 85035 micro driver set, 35 pieces.
- MulWark magnetic mini screwdrivers, 6.
- HANGLIFE heat-set insert tips: M2 / M2.5 / M3 / M4 / M5 / M6, compatible with soldering iron.
- iFixit Jimmy: electronics prying and opening tool.
- Metal spudger and pry tool kit.
- iFixit Prying and Opening Tool Assortment: plastic/metal openers and picks for casings and flex work.

## Test leads and probes

- Pomona 3782 minigrabber/banana plug set (pack of 2).
- EDGELEC 14 AWG 40" banana plug to alligator clip test leads: UL3135 heavy
  duty silicone (pack of 2).
- BlueStars 80BK-A Type K thermocouple bead probe: compatible with Fluke
  multimeters and most clamp meters.
- LICHIFIT probe ground springs, 5. They fit the probes that came with the HO52S.
- onelinkmore BNC to dual 4 mm binding posts, 2. They connect the scope or generator to the Pomona minigrabbers. I
  checked that the red post is the centre pin.
- Cleqee P7022 4 mm male to 4 mm female banana plugs, 10.
- ELEGOO 30-piece test lead set: alligator clip double-end, 50 cm jumper wire.

## Solder, paste and flux

- **MG Chemicals 4885-227G**: 63/37 rosin-core leaded solder, 0.032" diameter,
  227 g spool. Through-hole, wire connections, single SMD joint hand soldering.
- **Wonderway Sn63/Pb37 T4 Solder Paste**: no-clean, 183 °C, 30 g syringe.
  SMD multi-pad components. Refrigerate after opening; bring to room temperature
  before use; shelf life ~6–12 months; check expiry before each use. Label with
  open date. Do not return dispensed paste to the syringe.
- **MECHANIC TY-V866**: rosin-core solder, 183 °C, 0.6 mm, 40 g.
- **MECHANIC XGZ40**: Sn63/Pb37 solder paste, 183 °C.
- **MG Chemicals 8342**: RA rosin flux paste, 9.5 g syringe. SMD rework, pad
  prep, braid prep. Clean residue after use with 99% IPA, especially for boards
  that will remain powered, be exposed to humidity, or be installed in vehicles.
- **Smooth Flow Tack Flux**: no-clean, 10cc syringe with plunger and tip.
- **AMAOE M53**: no-clean flux paste, 10cc, 2.
- Blunt dispensing needles, 0.5 inch, 144 in 12 gauges. The gauge guide is in the
  [bench procedures](../bench/electronics-bench-reference.md).
- Silicone needle caps, 50.
- Blue syringe tip caps, 50.
- Syringe plunger, and a RELIFE RL-062D paste booster for pushing paste out of a syringe.

## Cleaning supplies

- 99% isopropyl alcohol: store sealed and away from hot work areas.
- HDPE dropper bottle (IPA application).
- MECHANIC TZ01 anti-static alcohol bottle, 4 oz.
- Cotton swabs.
- Acid brushes, 3/8 inch, 36.
- Anti-static fibre brushes, one single and a Mr.Yang pack of 5.
- 14-piece port cleaning brush set.
- Cordless air duster.
- MaAnt MY-065 cleaning sponge.
- Black finger cots, 100.
- Kimtech Science KimWipes: 4.4 × 8.4 in, 1-ply, 286 count. Lint-free lens
  and PCB wipes.
- Screen cleaner spray 16oz: LCD/LED/OLED safe, for microscope and display cleaning.

## Stencils, tape and coating

- AMAOE solder paste knives, one pair with aluminium handles and one P and Q pair.
- RELIFE TK1 ceramic paste scraper.
- Chip Quik squeegee for solder paste stencil application (qty 5).
- ELEGOO 4-pack polyimide (Kapton) tape: 1/8", 1/4", 1/2", 1" widths, silicone
  adhesive. Masking, PCB insulation, SMD rework heat shielding.
- MG Chemicals 422C silicone conformal coating, with a UV indicator.
- MMOBIEL 2 mm white double-sided adhesive tape: 50 m roll. Flex-cable and panel re-adhesion.

## Wiring and connections

- Heat shrink tubing assortment: 270 pcs, 3:1 with glue, multiple sizes.
- Wirefy solder seal wire connectors: heat shrink butt connectors, waterproof
  self-solder. Stock: 100 pc, 120 pc, and 150 pc packs.

## Component storage

- AideTek BOXALL organizer, 144 compartments per box. It fits 0603, 0805 and 1206 parts. I use it for resistors,
  capacitors and small surface-mount parts.
- AideTek BOX-ALL-48 organizer, 48 lidded compartments.
- Clear self-locking component boxes, 50.
- Blue surface-mount component boxes, 5.
- DYMO LetraTag 100H label maker. It takes 12 mm LetraTag tape.

## Practice kits

- Gikfun EK7028 surface-mount practice board.
- Gikfun EK1999 retro game soldering kit.
- Gikfun GK1023 surface-mount practice kit.

## What isn't confirmed

- **In my records without a purchase entry:** the three Gikfun kits above.
- **Not tested yet:** many of the small repair tools on this page came from my order list. A listing here means I have
  the tool, or the order shows it was delivered. It doesn't mean I've used it on a job.
