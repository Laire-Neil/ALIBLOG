#!/bin/bash

# EVSU-OC ALIBLOG - Automated Installation Script (macOS/Linux)
# This script installs all dependencies and sets up the system

echo "========================================"
echo "EVSU-OC ALIBLOG - Installation Script"
echo "========================================"
echo ""

# Check if Python is installed
echo "[1/4] Checking Python installation..."
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python 3 is not installed!"
    echo ""
    echo "Please install Python from: https://www.python.org/downloads/"
    echo ""
    exit 1
fi
python3 --version
echo "Python is installed!"
echo ""

# Upgrade pip
echo "[2/4] Upgrading pip..."
python3 -m pip install --upgrade pip
echo ""

# Install dependencies
echo "[3/4] Installing required packages..."
echo "This may take a few minutes..."
echo ""
pip3 install qrcode[pil]==7.4.2 Pillow==10.1.0 tkcalendar==1.6.1
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to install dependencies!"
    echo ""
    echo "Please try manually:"
    echo "  pip3 install qrcode[pil] Pillow tkcalendar"
    echo ""
    exit 1
fi
echo ""
echo "All packages installed successfully!"
echo ""

# Create necessary directories
echo "[4/4] Creating directories..."
mkdir -p database
mkdir -p assets/qr_codes
echo "Directories created!"
echo ""

# Installation complete
echo "========================================"
echo "Installation Complete!"
echo "========================================"
echo ""
echo "To run the application, execute:"
echo "  python3 main.py"
echo ""
echo "Default admin credentials:"
echo "  Username: admin"
echo "  Password: admin123"
echo ""
