#!/usr/bin/env bash

# Osaka Theme Installation Script
# Installs theme components to user directories (do not run as root).

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

print_status() { echo -e "${GREEN}[✓]${NC} $1"; }
print_error() { echo -e "${RED}[✗]${NC} $1"; }
print_info() { echo -e "${YELLOW}[!]${NC} $1"; }

usage() {
  cat <<'EOF'
Usage: ./install.sh [options]

Install Osaka theme components under your home directory (never run as root).

Options:
  -h, --help                 Show this help
  -c, --components LIST      Comma-separated components (see below)

Environment:
  COMPONENTS                 Same as --components if no -c flag
  INSTALL_FONTS              auto | 0 | 1
                             auto (default): install fonts only if fonts/ exists in this repo
                             0: never copy fonts
                             1: require fonts/ (exit with error if missing)

Components:
  all          Everything (default): gnome, terminals, fonts (if available), wallpapers, docs
  gnome        GTK/GNOME Shell theme → ~/.themes or ~/.local/share/themes
  terminals    ghostty + alacritty + oh-my-posh configs
  ghostty, alacritty, omp   Individual terminal configs (omp = oh-my-posh)
  fonts        Copy bundled fonts (only if fonts/ present or INSTALL_FONTS=1)
  wallpapers   Background images
  docs         Palette reference → ~/.local/share/osaka-theme/

Examples:
  ./install.sh
  ./install.sh -c gnome,ghostty
  COMPONENTS=wallpapers,docs ./install.sh
  INSTALL_FONTS=0 ./install.sh
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

COMPONENTS_RAW="${COMPONENTS:-all}"
if [[ -z "${COMPONENTS_RAW// /}" ]]; then
  COMPONENTS_RAW="all"
fi
INSTALL_FONTS="${INSTALL_FONTS:-auto}"

while [[ $# -gt 0 ]]; do
  case "$1" in
    -c|--components)
      COMPONENTS_RAW="${2:?}"
      shift 2
      ;;
    *)
      print_error "Unknown option: $1"
      usage
      exit 1
      ;;
  esac
done

# Normalize component list into bash array COMPONENT_LIST
COMPONENT_LIST=()
INSTALL_ALL=0

IFS=',' read -ra _parts <<< "$COMPONENTS_RAW"
for _p in "${_parts[@]}"; do
  _p=$(echo "$_p" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//' | tr '[:upper:]' '[:lower:]')
  [[ -z "$_p" ]] && continue
  case "$_p" in
    all)
      INSTALL_ALL=1
      COMPONENT_LIST=()
      ;;
    terminals)
      COMPONENT_LIST+=(ghostty alacritty omp)
      ;;
    oh-my-posh|oh_my_posh|posh)
      COMPONENT_LIST+=(omp)
      ;;
    *)
      COMPONENT_LIST+=("$_p")
      ;;
  esac
done

should_install() {
  local c="$1"
  if (( INSTALL_ALL )); then
    return 0
  fi
  local x
  for x in "${COMPONENT_LIST[@]}"; do
    [[ "$x" == "$c" ]] && return 0
  done
  return 1
}

if [[ "$EUID" -eq 0 ]]; then
  print_error "Do not run this script as root. It installs to user directories."
  exit 1
fi

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}   Osaka Theme Installation${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

if (( INSTALL_ALL )); then
  print_info "Components: all"
else
  print_info "Components: ${COMPONENT_LIST[*]}"
fi

print_info "Creating installation directories..."

THEME_DIR=""
if [[ -d "$HOME/.themes" ]]; then
  THEME_DIR="$HOME/.themes"
elif [[ -d "$HOME/.local/share/themes" ]]; then
  THEME_DIR="$HOME/.local/share/themes"
else
  THEME_DIR="$HOME/.local/share/themes"
  mkdir -p "$THEME_DIR"
  print_status "Created $THEME_DIR"
fi

mkdir -p "$HOME/.config/ghostty/themes"
mkdir -p "$HOME/.config/alacritty"
mkdir -p "$HOME/.config/oh-my-posh"
mkdir -p "$HOME/.local/share/fonts"
mkdir -p "$HOME/.local/share/backgrounds"
mkdir -p "$HOME/Pictures/wallpapers"

print_status "Directories ready"

# GNOME theme
if should_install gnome; then
  echo ""
  print_info "Installing GNOME theme..."
  if [[ -d "$SCRIPT_DIR/themes/gnome/Osaka-Green-Dark-Compact" ]]; then
    cp -r "$SCRIPT_DIR/themes/gnome/Osaka-Green-Dark-Compact" "$THEME_DIR/"
    print_status "GNOME theme installed to $THEME_DIR/Osaka-Green-Dark-Compact"
  else
    print_error "GNOME theme not found in package"
  fi
fi

# Terminal themes
if should_install ghostty; then
  echo ""
  print_info "Installing Ghostty theme..."
  if [[ -f "$SCRIPT_DIR/terminal-themes/ghostty/osaka" ]]; then
    cp "$SCRIPT_DIR/terminal-themes/ghostty/osaka" "$HOME/.config/ghostty/themes/"
    print_status "Ghostty theme installed"
  else
    print_error "Ghostty theme not found"
  fi
fi

if should_install alacritty; then
  echo ""
  print_info "Installing Alacritty theme..."
  if [[ -f "$SCRIPT_DIR/terminal-themes/alacritty/osaka.toml" ]]; then
    cp "$SCRIPT_DIR/terminal-themes/alacritty/osaka.toml" "$HOME/.config/alacritty/"
    print_status "Alacritty theme installed"
  else
    print_error "Alacritty theme not found"
  fi
fi

if should_install omp; then
  echo ""
  print_info "Installing Oh-My-Posh theme..."
  if [[ -f "$SCRIPT_DIR/terminal-themes/oh-my-posh/osaka.omp.json" ]]; then
    cp "$SCRIPT_DIR/terminal-themes/oh-my-posh/osaka.omp.json" "$HOME/.config/oh-my-posh/"
    print_status "Oh-My-Posh theme installed"
  else
    print_error "Oh-My-Posh theme not found"
  fi
fi

# Fonts
if should_install fonts; then
  echo ""
  print_info "Installing fonts..."
  FONTS_DIR="$SCRIPT_DIR/fonts"
  FIRACODE="$FONTS_DIR/fira-code"
  MESLO="$FONTS_DIR/meslolgs/MesloLGS Nerd Font Mono"

  install_fonts=0
  if [[ "$INSTALL_FONTS" == "1" ]]; then
    install_fonts=1
  elif [[ "$INSTALL_FONTS" == "0" ]]; then
    install_fonts=0
  else
    if [[ -d "$FIRACODE" ]] && compgen -G "$FIRACODE/*.ttf" >/dev/null; then
      install_fonts=1
    elif [[ -d "$MESLO" ]]; then
      install_fonts=1
    fi
  fi

  if (( install_fonts )); then
    if [[ "$INSTALL_FONTS" == "1" ]] && [[ ! -d "$FONTS_DIR" ]]; then
      print_error "INSTALL_FONTS=1 but fonts/ is missing. Clone fonts locally or use INSTALL_FONTS=auto."
      exit 1
    fi
    if [[ -d "$FIRACODE" ]] && compgen -G "$FIRACODE/*.ttf" >/dev/null; then
      cp "$FIRACODE"/*.ttf "$HOME/.local/share/fonts/" 2>/dev/null || true
      FONT_COUNT=$(find "$FIRACODE" -maxdepth 1 -name '*.ttf' | wc -l)
      print_status "Installed $FONT_COUNT FiraCode Nerd Font files"
    elif [[ "$INSTALL_FONTS" == "1" ]]; then
      print_error "FiraCode fonts not found under fonts/fira-code"
    fi
    if [[ -d "$MESLO" ]]; then
      cp -r "$MESLO" "$HOME/.local/share/fonts/"
      print_status "MesloLGS Nerd Font installed"
    elif [[ "$INSTALL_FONTS" == "1" ]]; then
      print_error "MesloLGS fonts not found under fonts/meslolgs"
    fi
    if command -v fc-cache >/dev/null 2>&1; then
      fc-cache -fv "$HOME/.local/share/fonts" >/dev/null 2>&1
      print_status "Font cache refreshed"
    fi
  else
    print_info "Skipping fonts (no fonts/ in repo, or INSTALL_FONTS=0). Install from https://www.nerdfonts.com/"
  fi
fi

# Wallpapers
if should_install wallpapers; then
  echo ""
  print_info "Installing wallpapers..."
  if [[ -f "$SCRIPT_DIR/wallpapers/osaka-jade-bg-2.jpg" ]]; then
    cp "$SCRIPT_DIR/wallpapers/osaka-jade-bg-2.jpg" "$HOME/.local/share/backgrounds/"
    cp "$SCRIPT_DIR/wallpapers/osaka-jade-bg-2.jpg" "$HOME/Pictures/wallpapers/" 2>/dev/null || true
    print_status "Wallpaper installed"
  else
    print_error "Wallpaper not found"
  fi
fi

# Documentation
if should_install docs; then
  echo ""
  print_info "Installing documentation..."
  if [[ -f "$SCRIPT_DIR/docs/osaka-palette.md" ]]; then
    mkdir -p "$HOME/.local/share/osaka-theme"
    cp "$SCRIPT_DIR/docs/osaka-palette.md" "$HOME/.local/share/osaka-theme/"
    print_status "Documentation installed to $HOME/.local/share/osaka-theme/"
  else
    print_error "Documentation not found"
  fi
fi

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}   Installation Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo ""
echo "1. ${BLUE}Activate GNOME Theme:${NC}"
echo "   - GNOME Tweaks → Appearance → Applications → Osaka-Green-Dark-Compact"
echo "   - Or: gsettings set org.gnome.desktop.interface gtk-theme 'Osaka-Green-Dark-Compact'"
echo ""
echo "2. ${BLUE}Set wallpaper:${NC} ~/.local/share/backgrounds/osaka-jade-bg-2.jpg"
echo ""
echo "3. ${BLUE}Terminal:${NC} Ghostty theme=osaka; Alacritty import osaka.toml; Oh-My-Posh config path in README"
echo ""
echo "4. ${BLUE}Fonts:${NC} If skipped, install Nerd Fonts from upstream (see README)."
echo ""
echo -e "${GREEN}Enjoy your Osaka theme!${NC}"
