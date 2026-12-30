#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
echo "=== NetAssist 0.9 (EN) - Linux/macOS build ==="
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install PyQt5 pyinstaller
python -m PyInstaller --noconfirm --clean --windowed --onefile --name NetAssist main.py
echo "Done. Executable: dist/NetAssist"
