#!/bin/bash

# Transparent & Glassy Terminal Setup

echo "🎨 Setting up glassy terminal..."

# Install Alacritty with transparency
if ! command -v alacritty &> /dev/null; then
    sudo apt install -y alacritty
fi

# Create Alacritty config with transparency
mkdir -p ~/.config/alacritty
cat > ~/.config/alacritty/alacritty.yml << 'EOF'
window:
  opacity: 0.85
  decorations: full
  blur: true
  padding:
    x: 10
    y: 10

font:
  normal:
    family: "Fira Code"
    style: Regular
  size: 11

colors:
  primary:
    background: '#1e1e2e'
    foreground: '#cdd6f4'
  normal:
    black:   '#45475a'
    red:     '#f38ba8'
    green:   '#a6e3a1'
    yellow:  '#f9e2af'
    blue:    '#89b4fa'
    magenta: '#cba6f7'
    cyan:    '#94e2d5'
    white:   '#bac2de'

terminal:
  shell: /bin/bash

env:
  TERM: alacritty
EOF

# Install Kitty as alternative
sudo apt install -y kitty

# Create Kitty config with blur
mkdir -p ~/.config/kitty
cat > ~/.config/kitty/kitty.conf << 'EOF'
background_opacity 0.85
dynamic_background_opacity yes
blur_radius 10

font_family Fira Code
font_size 11

cursor_shape beam
cursor_blink_interval 0

theme Catppuccin-Mocha
EOF

# Install transparent gnome-terminal profile
profile_id=$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d "'")
gsettings set org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$profile_id/ use-transparent-background true
gsettings set org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$profile_id/ background-transparency-percent 15

# Install cool terminal utilities
sudo apt install -y \
    fzf \
    bat \
    exa \
    zsh \
    starship

# Configure ZSH with Oh My Zsh
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

echo "✅ Terminal setup complete!"