#!/bin/bash

# Osaka Theme Installation Script
# This script installs all components of the Osaka theme package

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get the directory where the script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}   Osaka Theme Installation${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Function to print status messages
print_status() {
    echo -e "${GREEN}[✓]${NC} $1"
}

print_error() {
    echo -e "${RED}[✗]${NC} $1"
}

print_info() {
    echo -e "${YELLOW}[!]${NC} $1"
}

# Check if running as root (we don't want that for user themes)
if [ "$EUID" -eq 0 ]; then
    print_error "Please do not run this script as root. It installs to user directories."
    exit 1
fi

# Create necessary directories
print_info "Creating installation directories..."

# GNOME theme directory
if [ -d "$HOME/.themes" ]; then
    THEME_DIR="$HOME/.themes"
elif [ -d "$HOME/.local/share/themes" ]; then
    THEME_DIR="$HOME/.local/share/themes"
else
    THEME_DIR="$HOME/.local/share/themes"
    mkdir -p "$THEME_DIR"
    print_status "Created $THEME_DIR"
fi

# Terminal config directories
mkdir -p "$HOME/.config/ghostty/themes"
mkdir -p "$HOME/.config/alacritty"
mkdir -p "$HOME/.config/oh-my-posh"
mkdir -p "$HOME/.local/share/fonts"
mkdir -p "$HOME/.local/share/backgrounds"
mkdir -p "$HOME/Pictures/wallpapers"

print_status "Directories ready"

# Install GNOME Theme
echo ""
print_info "Installing GNOME theme..."
if [ -d "$SCRIPT_DIR/themes/gnome/Osaka-Green-Dark-Compact" ]; then
    cp -r "$SCRIPT_DIR/themes/gnome/Osaka-Green-Dark-Compact" "$THEME_DIR/"
    print_status "GNOME theme installed to $THEME_DIR/Osaka-Green-Dark-Compact"
else
    print_error "GNOME theme not found in package"
fi

# Install Terminal Themes
echo ""
print_info "Installing terminal themes..."

# Ghostty theme
if [ -f "$SCRIPT_DIR/terminal-themes/ghostty/osaka" ]; then
    cp "$SCRIPT_DIR/terminal-themes/ghostty/osaka" "$HOME/.config/ghostty/themes/"
    print_status "Ghostty theme installed"
else
    print_error "Ghostty theme not found"
fi

# Alacritty theme
if [ -f "$SCRIPT_DIR/terminal-themes/alacritty/osaka.toml" ]; then
    cp "$SCRIPT_DIR/terminal-themes/alacritty/osaka.toml" "$HOME/.config/alacritty/"
    print_status "Alacritty theme installed"
else
    print_error "Alacritty theme not found"
fi

# Oh-My-Posh theme
if [ -f "$SCRIPT_DIR/terminal-themes/oh-my-posh/osaka.omp.json" ]; then
    cp "$SCRIPT_DIR/terminal-themes/oh-my-posh/osaka.omp.json" "$HOME/.config/oh-my-posh/"
    print_status "Oh-My-Posh theme installed"
else
    print_error "Oh-My-Posh theme not found"
fi

# Install Fonts
echo ""
print_info "Installing fonts..."

# FiraCode Nerd Font
if [ -d "$SCRIPT_DIR/fonts/fira-code" ] && [ "$(ls -A $SCRIPT_DIR/fonts/fira-code 2>/dev/null)" ]; then
    cp "$SCRIPT_DIR/fonts/fira-code"/*.ttf "$HOME/.local/share/fonts/" 2>/dev/null || true
    FONT_COUNT=$(ls -1 "$SCRIPT_DIR/fonts/fira-code"/*.ttf 2>/dev/null | wc -l)
    print_status "Installed $FONT_COUNT FiraCode Nerd Font files"
else
    print_error "FiraCode fonts not found in package"
fi

# MesloLGS Nerd Font
if [ -d "$SCRIPT_DIR/fonts/meslolgs/MesloLGS Nerd Font Mono" ]; then
    cp -r "$SCRIPT_DIR/fonts/meslolgs/MesloLGS Nerd Font Mono" "$HOME/.local/share/fonts/"
    print_status "MesloLGS Nerd Font installed"
else
    print_error "MesloLGS fonts not found in package"
fi

# Refresh font cache
print_info "Refreshing font cache..."
if command -v fc-cache >/dev/null 2>&1; then
    fc-cache -fv "$HOME/.local/share/fonts" >/dev/null 2>&1
    print_status "Font cache refreshed"
else
    print_error "fc-cache not found, please refresh fonts manually"
fi

# Install Wallpapers
echo ""
print_info "Installing wallpapers..."
if [ -f "$SCRIPT_DIR/wallpapers/osaka-jade-bg-2.jpg" ]; then
    cp "$SCRIPT_DIR/wallpapers/osaka-jade-bg-2.jpg" "$HOME/.local/share/backgrounds/"
    cp "$SCRIPT_DIR/wallpapers/osaka-jade-bg-2.jpg" "$HOME/Pictures/wallpapers/" 2>/dev/null || true
    print_status "Wallpaper installed"
else
    print_error "Wallpaper not found in package"
fi

# Copy Documentation
echo ""
print_info "Installing documentation..."
if [ -f "$SCRIPT_DIR/docs/osaka-palette.md" ]; then
    mkdir -p "$HOME/.local/share/osaka-theme"
    cp "$SCRIPT_DIR/docs/osaka-palette.md" "$HOME/.local/share/osaka-theme/"
    print_status "Documentation installed to $HOME/.local/share/osaka-theme/"
else
    print_error "Documentation not found"
fi

# Installation complete
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}   Installation Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo ""
echo "1. ${BLUE}Activate GNOME Theme:${NC}"
echo "   - Open GNOME Tweaks (install if needed: sudo apt install gnome-tweaks)"
echo "   - Go to Appearance > Themes > Applications"
echo "   - Select 'Osaka-Green-Dark-Compact'"
echo "   - Or use: gsettings set org.gnome.desktop.interface gtk-theme 'Osaka-Green-Dark-Compact'"
echo ""
echo "2. ${BLUE}Set Wallpaper:${NC}"
echo "   - Right-click desktop > Change Background"
echo "   - Select: $HOME/.local/share/backgrounds/osaka-jade-bg-2.jpg"
echo "   - Or use: gsettings set org.gnome.desktop.background picture-uri \"file://$HOME/.local/share/backgrounds/osaka-jade-bg-2.jpg\""
echo ""
echo "3. ${BLUE}Configure Terminal Themes:${NC}"
echo "   - Ghostty: Add 'theme = osaka' to ~/.config/ghostty/config"
echo "   - Alacritty: Import osaka.toml in your alacritty config"
echo "   - Oh-My-Posh: Use 'oh-my-posh init zsh --config ~/.config/oh-my-posh/osaka.omp.json'"
echo ""
echo "4. ${BLUE}Fonts:${NC}"
echo "   - Fonts are installed and ready to use"
echo "   - Restart applications to see new fonts"
echo ""
echo -e "${GREEN}Enjoy your Osaka theme!${NC}"

