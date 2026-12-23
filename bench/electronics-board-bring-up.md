# First power-up of a low-voltage circuit board

I use this sequence for hobby boards designed for an external low-voltage DC supply. Use the board’s expected input range, steady current and startup behaviour to choose the setup. Mains-powered equipment and unknown power stages call for their own service procedure.

## Check with the power disconnected

1. Inspect both sides for reversed parts, missed joints, solder bridges and debris. Trace the input pins and identify each rail and its own return before attaching clip leads. [Tracing low-voltage wiring](tracing-low-voltage-wiring.md)
2. Check rail-to-return resistance with the board unpowered and safely discharged. Short your probes first to account for lead resistance. Wait for a capacitive rail to settle. Compare with the design or a matching good board if available, since a beeper or a single low reading alone tells you little about a heavily loaded rail. [Fluke continuity guidance](https://www.fluke.com/en-us/learn/blog/electrical/what-is-continuity)
3. Set supply voltage, polarity and an appropriate initial current limit with the output disabled. Verify the settings and the lead assignment. For two supplies, check their output references against the circuit before connecting them.

### Current limits I start with

| Board | Voltage | First limit |
| --- | --- | --- |
| 3.3 V logic | 3.30 V | 0.10 A |
| 5 V boards and USB modules | 5.00 V | 0.20 A |
| 12 V and automotive boards | 12.00 V | 0.20 A |

These are starting points for my bench. If your board should draw more than this at idle, work out the limit from its design. I raise the limit by hand once the idle current looks right. A 5 V microcontroller board usually ends up at 0.5 to 1 A. [Supply settings](electronics-bench-reference.md#101-wanptek-aps3010h-30-v--10-a-primary-bench-supply) · [Full smoke test](electronics-bench-reference.md#103-smoke-test-protocol-any-new-or-repaired-board)

## Bring up power and confirm the rails

1. Enable the output and watch the current and supply mode. Switch off if the current climbs unexpectedly, the supply limits immediately in a way the design does not explain, or anything heats unexpectedly. Investigate the cause before changing the limit.
2. If the input behaves as expected, measure the input at the board and each rail at the load, across the correct pair of nodes. Sweep the board with a [thermal camera](electronics-bench-reference.md#127-thermal-master-p3-thermal-camera) or a suitable probe during the first minute. A part that heats faster than its neighbours is the first suspect. Add the intended load in steps and check for voltage sag, reset or excessive heating.
3. Record the supply settings, measured rail voltages and current, test connection or fixture, and results at startup and under load when available. Record any tests you still need before using the board in the project.

## Two examples

- **[Tomy Atomic Pinball](https://github.com/sjcundy/weekendmaker/blob/main/projects/tomy-atomic-pinball/README.md):** the game needs two separate supplies. I limited each one to between 0.1 and 0.2 A for the first start.
- **[Photo lightbox controller](https://github.com/sjcundy/weekendmaker/blob/main/projects/modular-lightbox/README.md):** with the strip lit white, the supply read 11.99 V, 1.165 A and 13.96 W. I didn't record how many LEDs were lit or the brightness, so it's one reading and not a limit. Write those down too, because without them the reading is hard to compare later.
