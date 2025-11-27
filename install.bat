@echo off
REM EVSU-OC ALIBLOG - Automated Installation Script
REM This script installs all dependencies and sets up the system

echo ========================================
echo EVSU-OC ALIBLOG - Installation Script
echo ========================================
echo.

REM Check if Python is installed
echo [1/4] Checking Python installation...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python is not installed or not in PATH!
    echo.
    echo Please install Python from: https://www.python.org/downloads/
    echo Make sure to check "Add Python to PATH" during installation.
    echo.
    pause
    exit /b 1
)
python --version
echo Python is installed!
echo.

REM Upgrade pip
echo [2/4] Upgrading pip...
python -m pip install --upgrade pip
if %errorlevel% neq 0 (
    echo WARNING: Failed to upgrade pip. Continuing anyway...
)
echo.

REM Install dependencies
echo [3/4] Installing required packages...
echo This may take a few minutes...
echo.
pip install qrcode[pil]==7.4.2 Pillow==10.1.0 tkcalendar==1.6.1
if %errorlevel% neq 0 (
    echo ERROR: Failed to install dependencies!
    echo.
    echo Please try manually:
    echo   pip install qrcode[pil] Pillow tkcalendar
    echo.
    pause
    exit /b 1
)
echo.
echo All packages installed successfully!
echo.

REM Create necessary directories
echo [4/4] Creating directories...
if not exist "database" mkdir database
if not exist "assets\qr_codes" mkdir assets\qr_codes
echo Directories created!
echo.

REM Installation complete
echo ========================================
echo Installation Complete!
echo ========================================
echo.
echo To run the application, execute:
echo   python main.py
echo.
echo Default admin credentials:
echo   Username: admin
echo   Password: admin123
echo.
pause
