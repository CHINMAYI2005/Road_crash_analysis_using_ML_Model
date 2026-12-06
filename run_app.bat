@echo off
title Road Safety Intelligence System (RSIS)
echo =====================================================================
echo    Road Safety Intelligence System (RSIS) - Auto Launcher
echo =====================================================================
echo.

cd /d "%~dp0"

REM 1. Verify Python Installation
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python is not detected in your system PATH!
    echo Please install Python 3.11 (or 3.10+) from https://www.python.org/
    echo IMPORTANT: Make sure to check "Add Python to PATH" during installation.
    echo.
    pause
    exit /b 1
)

echo [1/3] Python found:
python --version

REM 2. Setup Virtual Environment
if not exist ".venv" (
    echo.
    echo [2/3] First-time setup: Creating virtual environment (.venv)...
    python -m venv .venv
    call .venv\Scripts\activate.bat
    echo [INFO] Upgrading pip...
    python -m pip install --upgrade pip
    echo [INFO] Installing project dependencies from requirements.txt...
    pip install -r requirements.txt
) else (
    echo.
    echo [2/3] Activating virtual environment (.venv)...
    call .venv\Scripts\activate.bat
)

REM 3. Launch Web Application
echo.
echo [3/3] Starting Road Safety Intelligence Platform on http://127.0.0.1:5000 ...
echo [INFO] Opening default browser...
start "" http://127.0.0.1:5000

python app.py

pause
