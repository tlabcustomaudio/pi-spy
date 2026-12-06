# PI SPY – BIT SNITCHER

3D-printable box for a **Raspberry Pi** and an **8-channel 24 MHz USB logic analyzer**, for sniffing digital signals (UART, I²C, SPI, …). The analyzer sits in its own shell, unopened. Only the Pi's power connector and the analyzer's 10-pin header are reachable from outside (plus a small hole for the Pi 5 power button). The lid closes with four snap teeth.

**Ready-to-print STLs:** <https://makerworld.com/it/models/3754732-pi-spy-raspberry-pi-logic-analyzer-box#profileId-4320819> (MakerWorld)

Analyzer (Amazon.it): <https://www.amazon.it/dp/B0D868ST5C>

Review of the same type: <https://lygte-info.dk/review/Equipment%20Logic%20Analyzer%208%20channels%2024MHz%20UK.html>

![lid](lid-preview.png)

## Versions
| Version (STL folder on MakerWorld) | Board | Mounting |
|---|---|---|
| `pi3b+-heatsink` | Pi 3B+ | aluminium heatsink the size of the board, countersunk M2.5 screws from below |
| `pi3b+` | Pi 3B+ | 4 standoffs |
| `pi4` | Pi 4 | 4 standoffs |
| `pi5` | Pi 5 | 4 standoffs, hole in the short wall for the power button |

All four have the same footprint; they differ in the power window (micro-USB on the 3B+, USB-C on the 4 and 5), height, and extra vents on the 4 and 5. Port positions come from the official Raspberry Pi drawings, not from measuring boards. A Pi 4 or 5 without a heatsink runs hot: check `vcgencmd measure_temp`.

## Files
The STL files (base, lid, three logo parts for each version) are on MakerWorld, linked above; they are not in this repo.
- `WIRING.md` – how the Pi, the analyzer and the 10-pin header connect.
- `software/install.sh` – installs sigrok-cli, PulseView and the fx2lafw firmware on the Pi (not yet tried on a Pi).
- `software/capture.sh` – captures 8 channels at 1 MHz to a `.sr` file for PulseView.
- `RussoOne-Regular.ttf` – artwork font (SIL OFL).
- `DEVELOPMENT-NOTES.md` – project log.

## Printing
- 0.4 nozzle.
- Lid with the artwork face on the bed; multicolour = `lid` + the three `logo_*` as parts of one object.
- Analyzer seat: 49 × 27.9 × 14.5 mm, 55.1 with the header collar. Units differ a little between sellers: check yours with calipers.
- Pi hole pattern 58 × 49 mm (same on 3B+, 4, 5). With heatsink: 4 countersunk M2.5 screws from below (heatsink 7 mm thick). Without: 4 standoffs 4 mm tall with a pilot hole for a self-tapping screw.

## To verify
Width and height of the header window (estimated from a photo), screw length, and the Pi's temperature without a fan.
