# Controller wiring

These pinouts are read from the rev A schematic.

## Connectors

| Connector | Pin 1 | Pin 2 | Pin 3 |
|---|---|---|---|
| DC1 power (2-pin terminal block) | Supply + (to buck input) | Ground | — |
| LED strip (JST-XH 3-pin) | 5 V (buck output) | Data | Ground |
| SW2/PIR (JST-XH 3-pin) | 5 V | Input to D2 (GPIO4) | Ground |
| SW1 (JST-XH 2-pin) | Ground | Input to D3 (GPIO0) | — |

The LED data signal leaves the D1 Mini on D4 (GPIO2), passes through one channel of the SN74AHCT125 level shifter to raise it to 5 V, then through the 150 Ω resistor R1 to the strip.

For a plain button on SW2/PIR, use the Ground and Data pins only.

## WLED settings

| Setting | Value |
|---|---|
| LED output data pin | GPIO2 (D4) |
| Button 0 | GPIO0 (D3), SW1 |
| Button 1 | GPIO4 (D2), SW2 or PIR |
| LED count | Your strip length. About 40 at full white without the limiter |
| Automatic brightness limiter | On, 2,500 mA or less |

WLED starts with only 8 LEDs configured, so set the LED count after installing it.

Don't hold the SW1 button while the power comes on. It pulls GPIO0 to ground, and the ESP8266 then waits for new firmware and doesn't start WLED.
