# Wiring

```
 5 V supply ──► Pi power connector (micro-USB on the 3B+, USB-C on the 4 and 5): the only cable leaving the box, besides the 10-pin header
 Raspberry Pi ── USB-A port ──short internal USB-A → mini-USB cable──► analyzer (mini-USB)
 analyzer ── 10-pin header (exits through the window in the box) ──► Dupont wires to the circuit under test
```

- The Pi powers the analyzer through its USB port; no other supply is needed.
- 10-pin header (from the lygte-info review): takes Dupont wires, **two pins are ground, the rest are the 8 channels**. Pin order and wire colours depend on the supplied cable: **to be checked on the unit** and written below.
- Inputs 0–5.5 V (tried at 3.3 V and 5 V); each input has 100 Ω in series and 100 kΩ to ground, then an HC245 buffer. Always connect at least one ground to the circuit under test.

## To fill in after testing
| Pin | Channel | Wire colour |
|---|---|---|
| | | |
