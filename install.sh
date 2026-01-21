#!/bin/bash
# install.sh - Auto-installer untuk Netlify
# File ini akan diakses via: https://noxa-toolkit.netlify.app/install.sh

echo "[!] NOXA Toolkit Installer for Termux"
echo "[+] Version: 3.2.1"
echo "[+] Downloading components..."

# Warna terminal
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Cek Termux
if [ ! -d "/data/data/com.termux" ]; then
    echo -e "${RED}[!] This script must be run in Termux${NC}"
    exit 1
fi

# Update system
echo -e "${YELLOW}[1] Updating package list...${NC}"
pkg update -y && pkg upgrade -y

# Install dependencies
echo -e "${YELLOW}[2] Installing dependencies...${NC}"
pkg install -y python python2 git wget curl hping3 nmap

# Create directory
mkdir -p ~/noxa-toolkit
cd ~/noxa-toolkit

# Download main script dari Netlify
echo -e "${YELLOW}[3] Downloading Noxa Toolkit...${NC}"
wget -q https://noxa-toolkit.netlify.app/noxa-main.py -O noxa.py
wget -q https://noxa-toolkit.netlify.app/config.json -O config.json

# Download tools
echo -e "${YELLOW}[4] Downloading additional tools...${NC}"
git clone https://github.com/gkbrk/slowloris.git 2>/dev/null || echo "Slowloris already exists"
git clone https://github.com/jseidl/GoldenEye.git 2>/dev/null || echo "GoldenEye already exists"

# Install Python packages
echo -e "${YELLOW}[5] Installing Python packages...${NC}"
pip install requests beautifulsoup4

# Set permissions
chmod +x noxa.py
chmod +x ~/noxa-toolkit/slowloris/slowloris.py

echo -e "${GREEN}"
echo "========================================"
echo " Installation Complete!"
echo "========================================"
echo " To start Noxa Toolkit:"
echo "   cd ~/noxa-toolkit"
echo "   python noxa.py"
echo ""
echo " For updates visit:"
echo "   https://noxa-toolkit.netlify.app"
echo "========================================"
echo -e "${NC}"