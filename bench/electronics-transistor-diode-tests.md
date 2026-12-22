# Learning: Identifying and Testing Transistors and MOSFETs with Diode Mode

**Created:** 2026-12-07
**Source case:** a piano-playing Santa repair. All example readings were taken in circuit on that board with no markings legible.
**Status:** Learning reference. Pinouts worked out this way stay ⚠️ unverified until checked against the exact part's datasheet.

---

## 1. The rules every reading depends on

| Rule | What it means at the meter |
|---|---|
| **Red is +** in diode mode | A reading means current flows **red → black** through a junction: red is on the P side, black on the N side. |
| **One silicon junction = 0.5–0.8 V** | Readings well above that (about 1–2 V or more) are a resistor, an LED, or two junctions in series, not a single junction. |
| **OL** = open | No conduction in that direction. A reading that **keeps climbing** is a capacitor on the board charging, so treat it as OL. |
| **Diode vs resistor** | A **diode reads one way only**. A **resistor reads about the same both ways**. |
| **BJT = two junctions, both on the base** | NPN: **red on the base** reads to both other pins. PNP: **black on the base** reads from both other pins. |
| **Collector vs emitter** | Base–collector usually reads **slightly lower** than base–emitter. Trust this only when the gap is about **0.02 V or more**. |
| **MOSFET = one junction (the body diode)** | N-channel: **red on the source, black on the drain** reads 0.4–0.7 V. The gate is insulated, so any reading to the gate comes from parts on the board (often a gate–source resistor). |

### What "probably fine" looks like
- 🟢 The expected junctions read **0.5–0.8 V** in the right direction.
- ⚪ The reverse directions read **OL**.
- No pair reads **close to 0 V both ways**. That would be a 🔴 **short**, the most common way transistors and MOSFETs fail.
- **Matching parts** (same footprint and same job on the board) give **the same six numbers**. A fault rarely produces identical numbers on two parts.

---

## 2. The six-reading test (repeatable steps)

1. Unplug the board and remove the batteries. Discharge the large capacitors.
2. Set the meter to **diode mode**.
3. Number the pins **1-2-3** the same way every time. Here: **flat face on the left, pin 1 first**.
4. Before each reading, **short all three pins together** for a second (tweezers or a screwdriver tip). This clears any charge on a MOSFET gate.
5. Measure all six red → black combinations. **Hold the leads on for 5 seconds** and note whether the value is steady or climbing.
6. Fill in the grid below (rows = red pin, columns = black pin) and compare the pattern with §3.

| Red ↓ / Black → | 1 | 2 | 3 |
|---|---|---|---|
| **1** | — | | |
| **2** | | — | |
| **3** | | | — |

**Legend used in the grids below:**
🟢 **bold** = transistor junction (identifies the part) · ⚪ OL = open (expected) · 🟡 = path through parts on the board (not the transistor itself) · 🔴 = short (fault)

---

## 3. Pattern cheat sheet

| Pattern in the six readings | It is | How to find the pins |
|---|---|---|
| **Two** 🟢 readings, **same polarity** on one shared pin | **BJT** | The shared pin is the **base**. Red on it = **NPN**, black on it = **PNP**. The lower reading goes to the **collector**. |
| **One** 🟢 one-way reading, the rest OL (or symmetric 🟡 resistor readings) | **MOSFET** | The pin left out of the one-way reading is the **gate**. N-channel: red = **source**, black = **drain**. |
| Two shared readings of **1.0–1.4 V** | **Darlington** | As for a BJT |
| Any pair **close to 0 V both ways** | 🔴 **Short** | Lift a leg and test again before condemning it |
| A pattern that fits nothing | Maybe not a transistor (regulator, triac, dual diode) | Look closer; it isn't necessarily faulty |

---

## 4. Worked examples from the Santa board

### Q1 and Q2: NPN, **B1 · C2 · E3**

Both parts gave identical readings.

| Red ↓ / Black → | 1 | 2 | 3 |
|---|---|---|---|
| **1** | — | 🟢 **0.69** | 🟢 **0.80** |
| **2** | ⚪ OL | — | 🟡 0.90 |
| **3** | ⚪ OL | 🟡 0.69 | — |

```text
        ┌─────┐
        │ Q1  │  flat face toward the left
        └┬─┬─┬┘
         1 2 3
         B C E
```

- **Type and base:** red on pin 1 reads to **both** other pins (0.69 and 0.80), and black on pin 1 reads nothing (OL, OL). That makes pin 1 the base of an **NPN**.
- **Collector or emitter:** **0.69 is lower than 0.80**, so pin 2 is the **collector** and pin 3 the **emitter**. ⚠️ A 0.11 V gap is larger than usual, so the board may be raising the emitter reading.
- **The 🟡 readings:** pins 2↔3 conduct both ways, but collector–emitter on a lone NPN is OL. The **3→2 reading of 0.69** fits a **protection diode** across the transistor, normal when it drives a motor (the M+/M2 pads).
- **Verdict: fine.** No reading near 0, normal junction values, and **Q1 and Q2 match exactly**.

---

### Q5 and Q6: NPN with a base–emitter resistor, **E1 · C2 · B3**

Both parts gave identical readings. This could be a "digital" (pre-biased) transistor, or a resistor on the board.

| Red ↓ / Black → | 1 | 2 | 3 |
|---|---|---|---|
| **1** | — | 🟡 1.09 | 🟡 0.754 |
| **2** | ⚪ OL | — | ⚪ OL |
| **3** | 🟢 **0.68** | 🟢 **0.68** | — |

```text
        ┌─────┐
        │ Q5  │
        └┬─┬─┬┘
         1 2 3
         E C B
```

- **Type and base:** red on pin 3 reads to **both** other pins (0.68, 0.68), so pin 3 is the base of an **NPN**.
- **Collector:** pin 2 **never conducts as red** (OL, OL). On an NPN that's the **collector**.
- **Emitter:** the lower-reading rule fails here because both readings are **0.68**. Instead, **1↔3 reads both ways (0.754 / 0.68)**, which is a **resistor**. Built-in resistors sit between base and emitter, so pin 1 is the **emitter**.
- **Confirmation:** **1→2 = 1.09 V** ≈ resistor drop (about 0.4 V) + base–collector junction (0.68 V). The path goes through the resistor, so it reads higher than a single junction.
- **Verdict: fine.** The two parts match exactly and nothing reads near 0.

---

### Q3: N-channel MOSFET, **S1 · D2 · G3**

This part had no matching twin to compare against.

| Red ↓ / Black → | 1 | 2 | 3 |
|---|---|---|---|
| **1** | — | 🟢 **0.58** (body diode) | 🟡 0.55 (resistor) |
| **2** | ⚪ **OL** | — | ⚪ OL |
| **3** | 🟡 0.60 (resistor) | 🟡 0.62 (resistor + diode) | — |

```text
        ┌─────┐
        │ Q3  │
        └┬─┬─┬┘
         1 2 3
         S D G
```

- **Not a BJT:** pin 1 reads to both others as red, **and so does pin 3**. A BJT has only one pin that does that.
- **Drain:** pin 2 never conducts as red, so it's the N side of every path: the **drain**.
- **The deciding comparison with Q5:**

  | | Path from pin 1 to pin 2 | Base or gate path to pin 2 | Meaning |
  |---|---|---|---|
  | Q5 (BJT) | **1.09** | 0.68 | Higher: the path goes **through a resistor** |
  | Q3 | **0.58** | 0.62 | **Lower: a direct junction** from 1 to 2, a **body diode** |

- **Gate:** **1↔3 reads about the same both ways (0.55 / 0.60)**, which is a gate–source **resistor**. **3→2 (0.62) is slightly higher than 1→2 (0.58)** because it goes through that resistor first, so pin 3 is the **gate**.
- **Verdict: probably fine.** **2→1 is OL**, so there's no drain–source short. ⚠️ Confidence is lower: no twin, and the first set of readings (before shorting the pins) didn't agree with the second.

---

### Q7: PNP, **base 3**, collector and emitter unknown

This part had no matching twin to compare against.

| Red ↓ / Black → | 1 | 2 | 3 |
|---|---|---|---|
| **1** | — | ⚪ climbs → OL (capacitor) | 🟢 **0.68** |
| **2** | 🟡 2.2 (steady) | — | 🟢 **0.67** |
| **3** | 🟡 1.88 (steady) | ⚪ OL | — |

```text
        ┌─────┐
        │ Q7  │
        └┬─┬─┬┘
         1 2 3
         ? ? B
```

- **Type and base:** **black on pin 3** reads from **both** other pins (0.68, 0.67), so pin 3 is the base of a **PNP**. 3→2 is OL, which is correct for the reverse direction.
- **Collector to emitter:** 1→2 **kept climbing**, which is a capacitor charging and counts as OL. That's correct for collector–emitter.
- **The 🟡 steady 2.2 V and 1.88 V readings:** these are **too high for one silicon junction** (0.5–0.8 V). A steady reading around 2 V means a resistor of roughly 2 kΩ, or an **LED**, connected to pin 1 on the board.
- **Collector or emitter:** **0.68 against 0.67 is a 0.01 V gap**, too small to trust, so they stay unknown.
- **Verdict: probably fine.** Both base junctions read normally and there's no short. To be sure, lift pin 1 and measure again.

---

## 5. Key takeaways

1. **Find the pin that reads to both others with the same polarity.** That's a BJT's base, and the polarity tells you NPN or PNP.
2. **A pin that never conducts as red** is the N side of everything: an NPN's collector, or an N-MOSFET's drain.
3. **Readings that are the same both ways mean a resistor**; one-way readings mean a junction. That's how you tell board parts from the transistor.
4. **Compare path readings:** going through a resistor adds voltage. A path that's *lower* than expected is a direct junction.
5. **Anything above about 0.8 V is not one junction**, and a climbing reading is a capacitor.
6. **Matching parts are the best in-circuit test.** Identical numbers on twins are strong evidence that both are fine.
7. **Zero current on a bench supply doesn't mean a dead board.** The Santa's controller was asleep, waiting for its push-button trigger.
