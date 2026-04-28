#!/bin/bash

# GNOME Extensions for glassy/custom look

echo "🧩 Installing GNOME Extensions for customization..."

# Install extension manager
sudo apt install -v gnome-shell-extension-manager -y

# List of popular extensions (UUIDs)
extensions=(
    "blur-my-shell@aunetx"           # Blur/glass effect
    "user-theme@gnome-shell-extensions.gcampax.github.com"
    "dash-to-dock@micxgx.gmail.com"
    "tray-icons@example.com"
    "gsconnect@andyholmes.github.io"
    "just-perfection-desktop@just-perfection"
)

# Install extensions via apt where available
sudo apt install -y \
    gnome-shell-extension-blur-my-shell \
    gnome-shell-extension-dash-to-dock \
    gnome-shell-extension-gsconnect \
    gnome-shell-extension-just-perfection

# Enable extensions
for ext in $(gnome-extensions list); do
    gnome-extensions enable $ext 2>/dev/null
done

# Configure Blur My Shell for glassy effect
gsettings set org.gnome.shell.extensions.blur-my-shell blur-enabled true
gsettings set org.gnome.shell.extensions.blur-my-shell blur-intensity 30
gsettings set org.gnome.shell.extensions.blur-my-shell sigma 30

echo "✅ GNOME Extensions installed and configured!"