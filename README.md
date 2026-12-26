# Orao Terminal

A 40-column serial / WiFi-modem terminal for the **PEL Orao** (6502, Yugoslav 1980s home computer), written in 6502 assembly. Talks to a **6551 ACIA** serial card, so it works with a WiFi modem (Hayes `AT` commands, e.g. a ZiModem/ESP8266 modem) for dialling telnet BBSes, or with a plain RS232 line.

Version 1.0 — by Kifla.

## Screenshots

> Rendered with the real font and screen layout from the source (not photos of hardware).

| Main menu | WiFi modem mode |
|---|---|
| ![](docs/screenshots/01-main-menu.png) | ![](docs/screenshots/02-wifi-mode.png) |
| Connected, ANSI | Phone book (CTL+I) |
| ![](docs/screenshots/03-connected-ansi.png) | ![](docs/screenshots/04-phonebook.png) |

![](docs/screenshots/05-hangup.png)

## Features

- 40 characters per row (6x8 glyphs on the 256x256 bit-mapped screen), lowercase aligned to the capitals' baseline
- Smooth scrolling in a 24-row area instead of clearing the screen; block cursor; destructive backspace (left arrow)
- Fixed top status bar: `ORAO Terminal v1.0`, bell indicator `B`, baud rate
- Fixed bottom row with key help
- Bell (BEL) beep, toggled with **PF2**
- ANSI subset: cursor movement (CUU/CUD/CUF/CUB, CHA, CUP/HVP), ED, EL, SGR (reverse video), DSR 6n, save/restore cursor, ESC c
- Software receive queue (80 bytes) with DTR flow control; tested at 4800 baud
- **Phone book** (CTL+I) with four entries; sends `ATDT host:port` and returns to the terminal
- Modes: WiFi modem (command help screen) and RS232 at 300 / 2400 / 4800 baud
- Croatian/Serbian UI text (IMENIK, KRAJ VEZE, ...)

## Keys

| Key | Action |
|---|---|
| PF1 | Clear text area (the status bar and bottom row are kept) |
| PF2 | Bell on/off (`B` in the status bar) |
| PF3 | Hang up: guard time, `+++`, guard time, `ATH`, then prints `KRAJ VEZE` |
| PF4 | Reset terminal |
| CTL+I | Phone book |
| Left arrow | Delete the previous character |

In the phone book: digits **1-4** move the selection, **CR** dials, **PF1** leaves.

Default entries (edit them in the source, label `:IMENT:`):

1. BBS.RETROCAMPUS.COM:6503
2. BBS.OUTSOFTWARE.IT:12848
3. PARTICLESBBS.DYNDNS.ORG:6400
4. ALCATRAZBBS.DDNS.NET:9000

## Loading

The tape (`tape/oraoterm_v10.wav` or `.tzx`) holds a BASIC loader `OTERM`, a `logo` block and the terminal `TERM40`. Load it with the usual Orao tape commands, or play the `.tzx` from a TZXDuino/CASDuino. The `.wav` is mono 16-bit, 44.1 kHz.

The program lives at `$0400`-`$1702` (engine at `$0800`, font at `$0B00`/`$0C00`, extras from `$0E00`), so it needs free RAM up to about `$1702`.

## Hardware assumptions

- 6551 ACIA at `$A000` (data), `$A800` (status), `$B000` (command/DTR), `$B800` (control)
- Video RAM `$6000`-`$7FFF`
- Key codes from the ROM routine at `$E5B0` (PF1 `$11`, PF2 `$12`, PF4 `$14`; PF3 `$13` assumed)
- CTRL is not reported by the ROM; it is read from keyboard matrix row `$87FD`, bit `$20` (0 = pressed)

### Not yet verified on real hardware

PF2 = `$12` and PF3 = `$13`, the beep via `$8800`, the 6551 status bit layout, that RAM above `$0E00` is free, and that the loader copes with an image up to `$1702`. Reports welcome as issues.

## Source

`src/oraoterm_v10.asm` is in the assembler syntax used in the original project (`:LABEL:`, `:START ADDRESS: $xxxx`, strings one character per line, `$hh` data bytes). Not assembled with any other tool; the TZX/WAV are built from the same code.

## Tools

- `tools/keytest.asm`, `tools/oraokeys.tzx`: key-matrix diagnostic used to find the CTRL key
- `tools/screenshot-renderer/`: Python script (needs Pillow) that renders the screenshots above from the font in the source

## Licence

Not chosen yet. Add a `LICENSE` file before publishing if you want others to reuse the code.
