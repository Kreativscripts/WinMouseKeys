# WinMouseKeys

WinMouseKeys is a lightweight **AutoHotkey v2** utility that remaps mouse side buttons into keyboard inputs, enabling faster and more consistent control across applications.

**Inspired by End Game “White Hive” tools** — minimal, purpose-built utilities that do one thing well and stay out of the way.

---

## What it does

When the script is running:

- **Mouse Button 4 (XButton1)** → `,`
- **Mouse Button 5 (XButton2)** → `.`

The remap is:
- system-wide
- temporary (active only while the script is running)
- non-destructive (no permanent OS changes)

---

## Why this exists

Some applications and workflows respond better to **keyboard input** than mouse navigation buttons.  
WinMouseKeys converts those side buttons into reliable keybinds, making them usable in:

- editors
- games
- creative tools
- custom workflows

without driver hacks or vendor software.

---

## Requirements

- Windows 10 / 11
- **AutoHotkey v2**

---

## First-time setup

Run:

```

Support.vbs

```

This will download and launch the official **AutoHotkey v2 installer** if it is not already present.

Download source:
https://www.autohotkey.com/download/ahk-v2.exe

---

## Start the script

Run:

```

bin\start-up.bat

```

The remap becomes active immediately.

To stop:
- exit AutoHotkey from the system tray, or
- press **Ctrl + Alt + Esc** (built-in emergency exit)

---

## Project structure

```

WinMouseKeys/
│
├─ README.md
├─ Support.vbs
└─ bin/
├─ start-up.bat
├─ system.ahk
└─ utils/
└─ gui.ahk

```

---

## Notes

- No data is collected.
- No background services are installed.
- No registry edits are made.
- Behavior is fully reversible by stopping the script.

---

## License

MIT