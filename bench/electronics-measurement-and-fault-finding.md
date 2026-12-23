# Troubleshooting electronics: which test instrument to use

I start with the symptoms, the circuit drawing and a visual inspection. I use a test instrument to answer a specific question before moving to the next area of the board. [Power and measurement tools](../tools/electronics-bench.md#power)

| Question | Bench check |
| --- | --- |
| Is a wire, switch or trace continuous? | Check it with the board unpowered. Use the resistance reading and isolate the path if parallel connections make the result unclear. [Tracing low-voltage wiring](tracing-low-voltage-wiring.md) |
| Is that resistor or capacitor the expected value? | Use the LCR tweezers for loose surface-mount passives. Check uncertain readings out of circuit and compare with the part tolerance and measurement conditions. |
| Is a diode or transistor suspect? | Use diode mode and compare both directions with the part documentation or a matching known-good part. An out-of-circuit component tester can help identify a part. Treat an automatic identification as a lead to verify against the datasheet. |
| Is power reaching the board? | Check the source, cable, input protection and regulator outputs in sequence. Use the USB tester for charger or cable questions and a meter at the board for the voltage it actually receives. |
| What heats first or changes under load? | Start with a safe [current-limited power-up](electronics-board-bring-up.md). A thermal view can show where to look, while voltage and resistance checks help explain what you found. |
| Is there ripple, or is a PWM signal clean? | Use an oscilloscope, and check its input limits first. [How I set mine up](electronics-bench-reference.md#look-at-a-signal) |
| Is a digital line active? | Confirm voltage levels, the pinout and the reference before adding a logic probe or UART adapter. Start with a known signal or expected log and use the capture to test the next hypothesis. |

For a dead board, inspect connectors, solder joints and obvious damage under magnification first. Check unpowered rail resistance, then verify input and regulator outputs if the board can be powered safely. Take a short thermal sweep and move to component tests in the part of the circuit implicated by those checks. Record the observed fault, the conditions you tested and the result after repair.

More detail in the bench reference: [finding a short on a rail](electronics-bench-reference.md#141-finding-a-short-on-a-rail), [dead board order](electronics-bench-reference.md#142-dead-board-triage-order), [which instrument for which job](electronics-bench-reference.md#120-which-instrument-for-which-job) and [thermal camera](electronics-bench-reference.md#127-thermal-master-p3-thermal-camera).
