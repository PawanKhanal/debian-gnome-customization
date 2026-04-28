#!/bin/bash

# Debian GNOME Customization Script
# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}🚀 Starting Debian GNOME Customization...${NC}"

# Update system
echo -e "${GREEN}📦 Updating system packages...${NC}"
sudo apt update && sudo apt upgrade -y

# Install essential tools
echo -e "${GREEN}🔧 Installing essential tools...${NC}"
sudo apt install -y \
    git curl wget \
    gnome-tweaks gnome-shell-extensions \
    dconf-editor dconf-cli \
    make build-essential \
    python3-pip nodejs npm \
    alacritty kitty \
    neofetch htop btop \
    gedit \
    flameshot \
    unzip p7zip-full

# Enable tap-to-click
echo -e "${GREEN}🖱️  Configuring touchpad...${NC}"
gsettings set org.gnome.desktop.peripherals.touchpad tap-to-click true
gsettings set org.gnome.desktop.peripherals.touchpad two-finger-scrolling-enabled true

# Install GNOME Extensions via command line
echo -e "${GREEN}🧩 Installing GNOME Extensions...${NC}"
sudo apt install -v gnome-shell-extensions

# Call other setup scripts
bash scripts/setup-gnome-extensions.sh
bash scripts/setup-terminal.sh
bash scripts/setup-themes.sh
bash scripts/setup-dock.sh

echo -e "${GREEN}✅ Customization Complete! Please restart GNOME (Alt+F2 → r)${NC}"