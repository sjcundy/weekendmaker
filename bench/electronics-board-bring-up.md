# First power-up of a low-voltage board

I use this sequence for hobby boards designed for an external low-voltage DC supply. Use the board’s expected input range, steady current and startup behaviour to choose the setup. Mains-powered equipment and unknown power stages call for their own service procedure.

## Check with the power disconnected

1. Inspect both sides for reversed parts, missed joints, solder bridges and debris. Trace the input pins and identify each rail and its own return before attaching clip leads. [Tracing low-voltage wiring](tracing-low-voltage-wiring.md)
2. Check rail-to-return resistance with the board unpowered and safely discharged. Short your probes first to account for lead resistance. Wait for a capacitive rail to settle. Compare with the design or a matching good board if available, since a beeper or a single low reading alone tells you little about a heavily loaded rail. [Fluke continuity guidance](https://www.fluke.com/en-us/learn/blog/electrical/what-is-continuity)
3. Set supply voltage, polarity and an appropriate initial current limit with the output disabled. Verify the settings and the lead assignment. For two supplies, check their output references against the circuit before connecting them.

## Bring up power and confirm the rails

1. Enable the output and watch the current and supply mode. Switch off if the current climbs unexpectedly, the supply limits immediately in a way the design does not explain, or anything heats unexpectedly. Investigate the cause before changing the limit.
2. If the input behaves as expected, measure the input at the board and each rail at the load, across the correct pair of nodes. Inspect suspect areas for heating with the thermal camera or a suitable probe. Add the intended load in steps and check for voltage sag, reset or excessive heating.
3. Record the supply settings, measured rail voltages and current, test connection or fixture, and results at startup and under load when available. Record any tests you still need before using the board in the project.
