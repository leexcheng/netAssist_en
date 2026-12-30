@echo off
setlocal
cd /d "%~dp0"
echo === NetAssist 0.9 (EN) - Windows build ===
echo.

set PYCMD=python
%PYCMD% --version >nul 2>&1 || set PYCMD=py -3
%PYCMD% --version
if errorlevel 1 (
    echo.
    echo Python 3 not found. Install Python 3.10 or 3.11 from python.org
    echo and enable "Add python.exe to PATH".
    pause
    exit /b 1
)

if not exist .venv (
    echo Creating virtual environment ...
    %PYCMD% -m venv .venv
    if errorlevel 1 ( echo venv creation failed & pause & exit /b 1 )
)
call .venv\Scripts\activate.bat

echo Installing dependencies ...
python -m pip install --disable-pip-version-check --upgrade pip
python -m pip install --disable-pip-version-check PyQt5 pyinstaller
if errorlevel 1 ( echo Dependency install failed & pause & exit /b 1 )

echo Building ...
python -m PyInstaller --noconfirm --clean --windowed --onefile --name NetAssist main.py
if errorlevel 1 ( echo PyInstaller failed & pause & exit /b 1 )

echo.
echo Done. Executable: dist\NetAssist.exe
pause
