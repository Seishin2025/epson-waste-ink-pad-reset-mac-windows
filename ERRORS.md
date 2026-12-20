# Epson Error Codes & Blinking Red Lights — IEEE 1284.4 `@BDC ST2` Reference (`InkDiag Studio v3.4.5`)

Complete engineering reference distinguishing **EEPROM Waste-Ink Counter Lockouts** (`E-11`, `E-12`, `2 Red LEDs Alternating`) from **Chipped Maintenance Box alerts** (`W-12 / T04D1 / C9344`) and **`$0` Mechanical / Optical / Mainboard Faults** (`034004`, `000041`, `031006`, `0x97`, `E-01`, `E-02`, `W-01`, `All LEDs Flashing`).

> **100% Honest Diagnostic Rule:** Never buy a waste-ink reset key blindly! Connect your printer via direct USB cable on **Windows 10/11** or **macOS 12+ (`M1–M4` & Intel)** and run **[InkDiag Studio's free `$0` USB scan](https://inkdiag.com/en/downloads)** first.

---

## 1. Waste-Ink Sponge Counter Lockouts & Pre-Alerts (`654` Write-Verified Models)

- **[Error E-11 (`An ink pad needs service`)](https://inkdiag.com/en/errors/e-11-ink-pad-needs-service)** — Rear Main Absorber (`0x0A`, max `6346 / 10913`) or Borderless Platen Strip (`0x10`, max `6348 / 1631`) reached `100.0%`. Clean/replace physical rear sponge tray first, then run surgical calibration with auto JSON EEPROM backup.
- **[Error E-12 (`Borderless printing ink pad end of life`)](https://inkdiag.com/en/errors/e-12-borderless-ink-pad)** — Borderless Platen Strip (`0x10`) reached `100%` while Main Tank is often still `35–50%`. Clean under-carriage absorber strip and calibrate only the Platen counter.
- **[2 Red Lights Blinking Alternately (`Ink + Paper LEDs`, Power solid)](https://inkdiag.com/en/errors/two-red-lights-blinking-alternately)** — Screenless EcoTank (`L3250`, `L3150`, `L3210`, `L3270`, `ET-2810`) `100%` EEPROM waste-ink lockout.
- **[2 Red Lights Blinking Simultaneously](https://inkdiag.com/en/errors/two-red-lights-blinking-simultaneously)** — Board-dependent Platen/Main lockout OR carriage obstruction; run free 3-second `@BDC ST2` USB scan to disambiguate.
- **[Status Monitor `"Service Required — End of Service Life"`](https://inkdiag.com/en/errors/status-monitor-service-required)** — OS popup triggered by internal waste-ink counter hitting `100%` (unrelated to refillable EcoTank ink levels).
- **[macOS Apple Silicon (`M1–M4`) & AirPrint Reset](https://inkdiag.com/en/errors/macos-airprint-ink-pad-reset)** — AirPrint over Wi-Fi hides IEEE 1284.4 EEPROM packets; use direct USB + Apple-notarized Universal2 InkDiag Studio.
- **[Power Cleaning Jumped Ink Pad to `100%`](https://inkdiag.com/en/errors/power-cleaning-ink-pad-full)** — Each Power Cleaning adds `+15%` to `+25%` to Main EEPROM counter and heavily soaks the sponge (high overflow risk — replace sponge!).
- **[Warning W-11 (`Ink pad nearing end of service life`)](https://inkdiag.com/en/errors/w-11-ink-pad-nearing-end)** — `90–95%` warning; pressing `OK` still prints. Enable free Read-Only Counter Sentinel.
- **[Blank Pages or Missing Colors with Full Tanks](https://inkdiag.com/en/errors/blank-pages-missing-colors-full-tank)** — Damper air-lock; rest `6–12h` after 1 normal cleaning and test with `<0.03%`-ink CMYK sheet instead of repeated Power Cleanings.

## 2. Chipped Maintenance Box Models (`$0` Software Key Needed)

- **[Error W-12 / W-13 / E-10 (`T04D1` / `C9344` / `C9345` Maintenance Box)](https://inkdiag.com/en/errors/w-12-w-13-maintenance-box)** — Models like `ET-3850`, `ET-4850`, `L3550`, `L6270`, `L8050` store capacity on the removable cartridge's CSIC chip. Wipe the 4 gold contacts or insert a new Maintenance Box (`$0` software key required).

## 3. `$0` Mechanical, Optical Sensor & Circuit Faults (Do NOT Buy a Reset Key!)

- **[Error 034004](https://inkdiag.com/en/errors/error-034004)** — Transparent CR linear encoder strip behind carriage is smudged with grease/ink or unhooked. Clean gently with damp cotton swab (never acetone!).
- **[Error 000041 / 000043](https://inkdiag.com/en/errors/error-000041-000043)** — Left-shaft circular PF rotary encoder disc dirty/loose or tiny paper scrap in rear feed rollers.
- **[Error 031006 / 031008](https://inkdiag.com/en/errors/error-031006-031008)** — Cleaning solution splashed onto printhead flat FFC ribbon pins or blew mainboard SMD micro-fuse `F1`. Unplug `24h` immediately and dry with `99%` IPA!
- **[Error 0x97](https://inkdiag.com/en/errors/error-0x97)** — Mainboard piezo voltage rail protection trip. Unplug all cables, hold Power `60s` to discharge capacitors, dry capping station.
- **[Error 0x9A / 0x9E](https://inkdiag.com/en/errors/error-0x9a-0x9e)** — Carriage rail drag, bent FFC pin, or jammed right-side rubber wiper blade.
- **[Error 0xEA / 0xE5](https://inkdiag.com/en/errors/error-0xea-0xe5)** — CR carriage motor overload (blue shipping tape, pinched CISS ink tubes, or clip on rail).
- **[Error E-01](https://inkdiag.com/en/errors/error-e-01)** — Generic LCD wrapper hiding specific `@BDC ST2` CR/PF/capping sub-code; unmask free over USB in InkDiag Studio.
- **[Scanner Error E-02 / 100016](https://inkdiag.com/en/errors/error-e-02-100016)** — Wide white CIS scanner flat cable partially unseated after opening top scanner deck.
- **[Warning W-01 (`Ghost Paper Jam`)](https://inkdiag.com/en/errors/error-w-01-paper-jam)** — Dislodged return spring on black plastic PE paper-edge lever after pulling paper backwards.
- **[All Front-Panel LEDs Flashing Together](https://inkdiag.com/en/errors/all-lights-flashing-epson)** — Fatal hardware error (`100016` / `034004`) or interrupted firmware recovery mode — NOT a waste-ink counter lockout!
