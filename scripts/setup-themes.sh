#!/bin/bash

# Theme installation for glassy/modern look

echo "🎨 Installing themes and icons..."

# Create themes directory
mkdir -p ~/.themes ~/.icons

# Install WhiteSur GTK Theme (macOS-like)
git clone https://github.com/vinceliuice/WhiteSur-gtk-theme.git /tmp/WhiteSur-gtk-theme
cd /tmp/WhiteSur-gtk-theme
./install.sh -c Dark -b /tmp/WhiteSur-gtk-theme/backgrounds -N glassy

# Install WhiteSur Icons
git clone https://github.com/vinceliuice/WhiteSur-icon-theme.git /tmp/WhiteSur-icon-theme
cd /tmp/WhiteSur-icon-theme
./install.sh

# Install Catppuccin theme (popular modern theme)
git clone https://github.com/catppuccin/gtk.git /tmp/Catppuccin-gtk
cp -r /tmp/Catppuccin-gtk/themes/* ~/.themes/

# Install Papirus Icons (modern, colorful)
sudo apt install -y papirus-icon-theme

# Apply theme using gsettings
gsettings set org.gnome.desktop.interface gtk-theme "WhiteSur-Dark"
gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark"
gsettings set org.gnome.shell.extensions.user-theme name "WhiteSur-Dark"

# Enable user themes extension
gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com

echo "✅ Themes installed!"