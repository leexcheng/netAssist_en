# NetAssist 0.9 - English UI build

Network debugging assistant (TCP Server / TCP Client / UDP) with an English user
interface. Converted from the Chinese original `netAssist-0.9` (PyQt5 5.11 /
Python 3.6, by SeniorZhu1994).

## What was changed

| Area | Change |
|---|---|
| `netAssitui.ui` + `netAssitui.py` | All widget texts translated (group boxes, check boxes, buttons, labels). |
| `main.py` | Status bar texts, protocol-dependent labels, file dialogs, message boxes, exit prompt. |
| `tcp_udp_ui.py`, `tcp_Logic.py`, `udp_Logic.py` | Runtime strings: status bar messages, client connect/disconnect notices, error and warning dialogs, appended-bytes dialog. |
| `main.py` (startup) | Removed the Qt translator that loaded `widgets_zh_CN_all.qm`. That file never existed in the package, so Qt's built-in dialogs stayed English anyway; now nothing pulls in Chinese. |
| `widgets_zh_CN.qm` | Deleted - it only contains Qt's built-in Chinese strings. |
| Layout | Left column maximum width 221 -> 250 px, window width 821 -> 900 px, so the longer English labels are not clipped. |
| Window title | `NetAssist 0.9 (EN)` so the two builds can be told apart. |

Code comments and docstrings are still Chinese - they are not visible in the UI
and were left untouched to keep the diff reviewable.

## Build the executable yourself

The build must run on Windows (PyInstaller does not cross-compile).

1. Install Python 3.10 or 3.11 from python.org, tick **Add python.exe to PATH**.
2. Double-click `build.bat`.
3. The result is `dist\NetAssist.exe` - a single portable file, no Python needed
   on the target machine.

`build.sh` does the same on Linux/macOS (useful for a quick smoke test, output is
`dist/NetAssist`).

Manual equivalent:

```
python -m pip install PyQt5 pyinstaller
python -m PyInstaller --noconfirm --clean --windowed --onefile --name NetAssist main.py
```

Run from source without building: `python main.py` (needs PyQt5).

## Notes

- `--onefile` produces one ~40 MB exe with a ~1 s start delay. Use `--onedir`
  in `build.bat` for a faster start and fewer antivirus false positives.
- Untouched pre-existing behaviour worth knowing: received bytes are decoded as
  UTF-8, undecodable data triggers the "Decode error - try hex display" hint;
  the appended-bytes dialog uses fixed geometry.
- The screenshot in `screenshot/` still shows the Chinese original.

## Licence

Original project: NetAssist 0.9 by SeniorZhu1994. This build only changes UI
texts. Check the original licence before redistributing.
