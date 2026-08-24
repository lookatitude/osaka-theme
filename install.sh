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

# Copy existing path to path.osaka-backup.TIMESTAMP before overwrite (unless OSAKA_INSTALL_FORCE=1).
# IMPORTANT: never leave backups inside discovery roots — GTK theme pickers and VS Code/Cursor treat
# sibling folders under ~/.themes or */extensions as extra installable themes.
backup_before_copy() {
  local dest="$1"
  if [[ "${OSAKA_INSTALL_FORCE:-}" == "1" ]]; then
    return 0
  fi
  if [[ ! -e "$dest" ]]; then
    return 0
  fi
  local ts bak_root base hint
  ts="$(date +%Y%m%d-%H%M%S)"
  bak_root="${HOME}/.local/share/osaka-theme/install-backups"
  base="$(basename "$dest")"

  if [[ "$dest" == *"/.vscode/extensions/"* || "$dest" == *"/.cursor/extensions/"* ]]; then
    mkdir -p "$bak_root"
    hint="vscode"
    [[ "$dest" == *"/.cursor/extensions/"* ]] && hint="cursor"
    print_info "Existing extension path preserved as ${bak_root}/${hint}-${base}.osaka-backup.${ts}"
    cp -a "$dest" "${bak_root}/${hint}-${base}.osaka-backup.${ts}"
    return 0
  fi

  # GTK / Shell theme dirs: picker lists every folder under ~/.themes and ~/.local/share/themes
  if [[ "$dest" == *"/.themes/"* || "$dest" == *"/.local/share/themes/"* ]]; then
    mkdir -p "$bak_root"
    print_info "Existing GTK theme preserved as ${bak_root}/gtk-${base}.osaka-backup.${ts}"
    cp -a "$dest" "${bak_root}/gtk-${base}.osaka-backup.${ts}"
    return 0
  fi

  print_info "Existing path preserved as ${dest}.osaka-backup.${ts}"
  cp -a "$dest" "${dest}.osaka-backup.${ts}"
}

# Remove stale *.osaka-backup.* trees left under discovery roots (see backup_before_copy note).
cleanup_extension_osaka_backups_in_roots() {
  local d x
  for d in \
    "${HOME}/.vscode/extensions" \
    "${HOME}/.cursor/extensions" \
    "${HOME}/.themes" \
    "${HOME}/.local/share/themes"
  do
    [[ -d "$d" ]] || continue
    for x in "$d"/*.osaka-backup.*; do
      [[ -e "$x" ]] || continue
      print_info "Removing stale backup from $(basename "$d"): $(basename "$x")"
      rm -rf "$x"
    done
  done
}

# Drop extensions.json rows that point at *.osaka-backup.* paths; keep one osaka-theme.osaka-night entry.
repair_extensions_json_osaka() {
  command -v python3 >/dev/null 2>&1 || return 0
  python3 - <<'PY'
import json
from pathlib import Path

def repair(path: Path) -> None:
    if not path.is_file():
        return
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except Exception:
        return
    if not isinstance(data, list):
        return
    out = []
    osaka = None
    for e in data:
        loc = e.get("location") or {}
        p = loc.get("path") or loc.get("fsPath") or ""
        rel = e.get("relativeLocation") or ""
        if ".osaka-backup." in p or ".osaka-backup." in rel:
            continue
        ident = (e.get("identifier") or {}).get("id")
        if ident == "osaka-theme.osaka-night":
            osaka = e
            continue
        out.append(e)
    if osaka is not None:
        out.append(osaka)
    path.write_text(json.dumps(out, separators=(",", ":")), encoding="utf-8")

for p in (
    Path.home() / ".cursor" / "extensions" / "extensions.json",
    Path.home() / ".vscode" / "extensions" / "extensions.json",
):
    repair(p)
PY
}

print_status() { echo -e "${GREEN}[✓]${NC} $1"; }
print_error() { echo -e "${RED}[✗]${NC} $1"; }
print_info() { echo -e "${YELLOW}[!]${NC} $1"; }

usage() {
  cat <<'EOF'
Usage: ./install.sh [options]

Install Osaka theme components under your home directory (never run as root).
Omarchy-style activation is separate: ./scripts/osaka-theme-set (or --activate).

Options:
  -h, --help                 Show this help
  -c, --components LIST      Comma-separated components (see below)
  --activate                 After install, run scripts/osaka-theme-set
  --uninstall                Remove paths listed in ~/.local/share/osaka-theme/installed-files.txt

Environment:
  COMPONENTS                 Same as --components if no -c flag
  INSTALL_FONTS              auto | 0 | 1
                             auto (default): install fonts only if fonts/ exists in this repo
                             0: never copy fonts
                             1: require fonts/ (exit with error if missing)
  OSAKA_INSTALL_FORCE        If set to 1, skip timestamped backups before overwriting existing
                             files or directories (default: backups enabled for config/theme targets).
  OSAKA_ACTIVATE             If set to 1, same as --activate

Components:
  all          Everything (default): all groups below, including Wayland/CLI/editor extras
  gnome        GTK/GNOME Shell theme
  terminals    ghostty + alacritty + oh-my-posh
  rice         Kitty + Waybar/Rofi/Dunst/SwayNC/wlogout + CLI/editors (alias: wayland, hypr)
  kitty, waybar, rofi, dunst, swaync, wlogout, btop, fastfetch, bat, delta, nvim, vscode
  fonts, wallpapers, docs
  ghostty, alacritty, omp   (omp = oh-my-posh)

Examples:
  ./install.sh
  ./install.sh -c gnome,wallpapers --activate
  ./install.sh --uninstall
  COMPONENTS=wallpapers,docs ./install.sh
  INSTALL_FONTS=0 ./install.sh
EOF
}

OSAKA_STATE_DIR="${HOME}/.local/share/osaka-theme"
INSTALLED_MANIFEST="${OSAKA_STATE_DIR}/installed-files.txt"
DO_ACTIVATE="${OSAKA_ACTIVATE:-0}"
DO_UNINSTALL=0

osaka_version() {
  if [[ -f "$SCRIPT_DIR/VERSION" ]]; then
    tr -d '[:space:]' <"$SCRIPT_DIR/VERSION"
  elif command -v git >/dev/null 2>&1 && [[ -d "$SCRIPT_DIR/.git" ]]; then
    git -C "$SCRIPT_DIR" describe --tags --always 2>/dev/null || echo "unknown"
  else
    echo "unknown"
  fi
}

record_install() {
  local path="$1"
  mkdir -p "$OSAKA_STATE_DIR"
  touch "$INSTALLED_MANIFEST"
  if ! grep -Fxq "$path" "$INSTALLED_MANIFEST" 2>/dev/null; then
    printf '%s\n' "$path" >>"$INSTALLED_MANIFEST"
  fi
}

write_version_stamp() {
  mkdir -p "$OSAKA_STATE_DIR"
  {
    echo "version=$(osaka_version)"
    echo "installed_at=$(date -Iseconds)"
    echo "repo=$SCRIPT_DIR"
  } >"$OSAKA_STATE_DIR/version"
  print_status "Version stamp → $OSAKA_STATE_DIR/version ($(osaka_version))"
}

do_uninstall() {
  if [[ ! -f "$INSTALLED_MANIFEST" ]]; then
    print_error "No install manifest at $INSTALLED_MANIFEST — nothing to uninstall"
    exit 1
  fi
  print_info "Uninstalling paths from $INSTALLED_MANIFEST"
  local path
  while IFS= read -r path; do
    [[ -z "$path" ]] && continue
    if [[ -e "$path" || -L "$path" ]]; then
      rm -rf "$path"
      print_status "Removed $path"
    fi
  done <"$INSTALLED_MANIFEST"
  rm -f "$INSTALLED_MANIFEST"
  rm -f "$OSAKA_STATE_DIR/version"
  print_status "Uninstall complete (GDM system gresource untouched — use scripts/install-gdm.sh --rollback)"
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
BAT_THEME_INSTALLED=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    -c|--components)
      COMPONENTS_RAW="${2:?}"
      shift 2
      ;;
    --activate)
      DO_ACTIVATE=1
      shift
      ;;
    --uninstall)
      DO_UNINSTALL=1
      shift
      ;;
    *)
      print_error "Unknown option: $1"
      usage
      exit 1
      ;;
  esac
done

if [[ "$DO_UNINSTALL" == "1" ]]; then
  if [[ "$EUID" -eq 0 ]]; then
    print_error "Do not run as root."
    exit 1
  fi
  do_uninstall
  exit 0
fi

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
    rice|hypr|wayland)
      COMPONENT_LIST+=(kitty waybar rofi dunst swaync wlogout btop fastfetch bat delta nvim vscode)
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
mkdir -p "$HOME/.config/kitty"
mkdir -p "$HOME/.config/waybar"
mkdir -p "$HOME/.config/rofi"
mkdir -p "$HOME/.config/dunst"
mkdir -p "$HOME/.config/swaync"
mkdir -p "$HOME/.config/wlogout"
mkdir -p "$HOME/.config/btop/themes"
mkdir -p "$HOME/.config/fastfetch"
mkdir -p "$HOME/.config/bat/themes"
mkdir -p "$HOME/.config/nvim/colors"
mkdir -p "$HOME/.config/osaka-theme"
mkdir -p "$HOME/.local/share/fonts"
mkdir -p "$HOME/.local/share/backgrounds"
mkdir -p "$HOME/Pictures/wallpapers"

print_status "Directories ready"

# Drop discovery-root backups so GTK / editor pickers only list the live theme
cleanup_extension_osaka_backups_in_roots

# GNOME theme
if should_install gnome; then
  echo ""
  print_info "Installing GNOME theme..."
  if [[ -d "$SCRIPT_DIR/themes/gnome/Osaka-Green-Dark-Compact" ]]; then
    backup_before_copy "$THEME_DIR/Osaka-Green-Dark-Compact"
    rm -rf "$THEME_DIR/Osaka-Green-Dark-Compact"
    cp -r "$SCRIPT_DIR/themes/gnome/Osaka-Green-Dark-Compact" "$THEME_DIR/"
    record_install "$THEME_DIR/Osaka-Green-Dark-Compact"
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
    backup_before_copy "$HOME/.config/ghostty/themes/osaka"
    cp "$SCRIPT_DIR/terminal-themes/ghostty/osaka" "$HOME/.config/ghostty/themes/"
    record_install "$HOME/.config/ghostty/themes/osaka"
    print_status "Ghostty theme installed"
  else
    print_error "Ghostty theme not found"
  fi
fi

if should_install alacritty; then
  echo ""
  print_info "Installing Alacritty theme..."
  if [[ -f "$SCRIPT_DIR/terminal-themes/alacritty/osaka.toml" ]]; then
    backup_before_copy "$HOME/.config/alacritty/osaka.toml"
    cp "$SCRIPT_DIR/terminal-themes/alacritty/osaka.toml" "$HOME/.config/alacritty/"
    record_install "$HOME/.config/alacritty/osaka.toml"
    print_status "Alacritty theme installed"
  else
    print_error "Alacritty theme not found"
  fi
fi

if should_install omp; then
  echo ""
  print_info "Installing Oh-My-Posh theme..."
  if [[ -f "$SCRIPT_DIR/terminal-themes/oh-my-posh/osaka.omp.json" ]]; then
    backup_before_copy "$HOME/.config/oh-my-posh/osaka.omp.json"
    cp "$SCRIPT_DIR/terminal-themes/oh-my-posh/osaka.omp.json" "$HOME/.config/oh-my-posh/"
    record_install "$HOME/.config/oh-my-posh/osaka.omp.json"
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
  installed_wp=0
  for wp in osaka-jade-bg-2.jpg osaka-jade-2560x1440.jpg osaka-jade-5120x1440.jpg; do
    if [[ -f "$SCRIPT_DIR/wallpapers/$wp" ]]; then
      backup_before_copy "$HOME/.local/share/backgrounds/$wp"
      cp "$SCRIPT_DIR/wallpapers/$wp" "$HOME/.local/share/backgrounds/"
      record_install "$HOME/.local/share/backgrounds/$wp"
      backup_before_copy "$HOME/Pictures/wallpapers/$wp"
      cp "$SCRIPT_DIR/wallpapers/$wp" "$HOME/Pictures/wallpapers/" 2>/dev/null || true
      record_install "$HOME/Pictures/wallpapers/$wp"
      installed_wp=1
    fi
  done
  if [[ "$installed_wp" -eq 1 ]]; then
    print_status "Wallpapers installed (source + 2560x1440 + 5120x1440)"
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
    backup_before_copy "$HOME/.local/share/osaka-theme/osaka-palette.md"
    cp "$SCRIPT_DIR/docs/osaka-palette.md" "$HOME/.local/share/osaka-theme/"
    record_install "$HOME/.local/share/osaka-theme/osaka-palette.md"
    print_status "Documentation installed to $HOME/.local/share/osaka-theme/"
  else
    print_error "Documentation not found"
  fi
fi

# Kitty
if should_install kitty; then
  echo ""
  print_info "Installing Kitty theme..."
  if [[ -f "$SCRIPT_DIR/terminal-themes/kitty/osaka.conf" ]]; then
    backup_before_copy "$HOME/.config/kitty/osaka.conf"
    cp "$SCRIPT_DIR/terminal-themes/kitty/osaka.conf" "$HOME/.config/kitty/"
    record_install "$HOME/.config/kitty/osaka.conf"
    print_status "Kitty → ~/.config/kitty/osaka.conf (add: include osaka.conf)"
  else
    print_error "Kitty theme not found"
  fi
fi

# Waybar
if should_install waybar; then
  echo ""
  print_info "Installing Waybar style..."
  if [[ -f "$SCRIPT_DIR/app-themes/waybar/style.css" ]]; then
    backup_before_copy "$HOME/.config/waybar/style.css"
    cp "$SCRIPT_DIR/app-themes/waybar/style.css" "$HOME/.config/waybar/"
    record_install "$HOME/.config/waybar/style.css"
    print_status "Waybar style.css installed (see also examples/waybar for a sample config)"
  else
    print_error "Waybar style not found"
  fi
  if [[ -f "$SCRIPT_DIR/examples/waybar/config.jsonc" ]]; then
    cp -f "$SCRIPT_DIR/examples/waybar/config.jsonc" "$HOME/.config/waybar/config.osaka.example.jsonc"
    print_status "Waybar sample → ~/.config/waybar/config.osaka.example.jsonc (merge into your config; non-destructive)"
  fi
fi

# Rofi
if should_install rofi; then
  echo ""
  print_info "Installing Rofi theme..."
  if [[ -f "$SCRIPT_DIR/app-themes/rofi/osaka.rasi" ]]; then
    backup_before_copy "$HOME/.config/rofi/osaka.rasi"
    cp "$SCRIPT_DIR/app-themes/rofi/osaka.rasi" "$HOME/.config/rofi/"
    record_install "$HOME/.config/rofi/osaka.rasi"
    print_status "Rofi osaka.rasi installed"
  else
    print_error "Rofi theme not found"
  fi
fi

# Dunst
if should_install dunst; then
  echo ""
  print_info "Installing Dunst config..."
  if [[ -f "$SCRIPT_DIR/app-themes/dunst/dunstrc" ]]; then
    backup_before_copy "$HOME/.config/dunst/dunstrc"
    cp "$SCRIPT_DIR/app-themes/dunst/dunstrc" "$HOME/.config/dunst/"
    record_install "$HOME/.config/dunst/dunstrc"
    print_status "Dunst dunstrc installed (restart dunst)"
  else
    print_error "Dunst config not found"
  fi
fi

# SwayNC
if should_install swaync; then
  echo ""
  print_info "Installing SwayNC style..."
  if [[ -f "$SCRIPT_DIR/app-themes/swaync/style-gtk4.css" ]]; then
    backup_before_copy "$HOME/.config/swaync/style.css"
    cp "$SCRIPT_DIR/app-themes/swaync/style-gtk4.css" "$HOME/.config/swaync/style.css"
    record_install "$HOME/.config/swaync/style.css"
    backup_before_copy "$HOME/.config/swaync/style-gtk3.css"
    cp "$SCRIPT_DIR/app-themes/swaync/style-gtk3.css" "$HOME/.config/swaync/style-gtk3.css"
    record_install "$HOME/.config/swaync/style-gtk3.css"
    print_status "SwayNC style.css (GTK4 default) + style-gtk3.css alternate — swaync-client reload-config"
  else
    print_error "SwayNC styles not found"
  fi
fi

# wlogout
if should_install wlogout; then
  echo ""
  print_info "Installing wlogout assets..."
  if [[ -f "$SCRIPT_DIR/app-themes/wlogout/style.css" ]]; then
    backup_before_copy "$HOME/.config/wlogout/style.css"
    cp "$SCRIPT_DIR/app-themes/wlogout/style.css" "$HOME/.config/wlogout/"
    record_install "$HOME/.config/wlogout/style.css"
    print_status "wlogout style.css installed"
  fi
  if [[ -f "$SCRIPT_DIR/app-themes/wlogout/layout" ]]; then
    backup_before_copy "$HOME/.config/wlogout/layout"
    cp "$SCRIPT_DIR/app-themes/wlogout/layout" "$HOME/.config/wlogout/"
    record_install "$HOME/.config/wlogout/layout"
    print_status "wlogout layout installed"
  fi
fi

# btop
if should_install btop; then
  echo ""
  print_info "Installing btop theme..."
  if [[ -f "$SCRIPT_DIR/cli-themes/btop/osaka.theme" ]]; then
    backup_before_copy "$HOME/.config/btop/themes/osaka.theme"
    cp "$SCRIPT_DIR/cli-themes/btop/osaka.theme" "$HOME/.config/btop/themes/"
    record_install "$HOME/.config/btop/themes/osaka.theme"
    print_status "btop osaka.theme → set color_theme=osaka in btop.conf"
  else
    print_error "btop theme not found"
  fi
fi

# Fastfetch
if should_install fastfetch; then
  echo ""
  print_info "Installing Fastfetch preset..."
  if [[ -f "$SCRIPT_DIR/cli-themes/fastfetch/osaka.jsonc" ]]; then
    backup_before_copy "$HOME/.config/fastfetch/osaka.jsonc"
    cp "$SCRIPT_DIR/cli-themes/fastfetch/osaka.jsonc" "$HOME/.config/fastfetch/"
    record_install "$HOME/.config/fastfetch/osaka.jsonc"
    print_status "fastfetch osaka.jsonc → fastfetch --config ~/.config/fastfetch/osaka.jsonc"
  else
    print_error "Fastfetch preset not found"
  fi
fi

# bat
if should_install bat; then
  echo ""
  print_info "Installing bat theme..."
  if [[ -f "$SCRIPT_DIR/cli-themes/bat/themes/Osaka.tmTheme" ]]; then
    backup_before_copy "$HOME/.config/bat/themes/Osaka.tmTheme"
    cp "$SCRIPT_DIR/cli-themes/bat/themes/Osaka.tmTheme" "$HOME/.config/bat/themes/"
    record_install "$HOME/.config/bat/themes/Osaka.tmTheme"
    BAT_THEME_INSTALLED=1
    print_status "bat Osaka.tmTheme installed (cache rebuild runs automatically when bat is installed)"
  else
    print_error "bat theme not found"
  fi
fi

# delta (git sidecar)
if should_install delta; then
  echo ""
  print_info "Installing delta gitconfig sidecar..."
  if [[ -f "$SCRIPT_DIR/cli-themes/delta/delta-osaka.gitconfig" ]]; then
    backup_before_copy "$HOME/.config/osaka-theme/delta-osaka.gitconfig"
    cp "$SCRIPT_DIR/cli-themes/delta/delta-osaka.gitconfig" "$HOME/.config/osaka-theme/"
    record_install "$HOME/.config/osaka-theme/delta-osaka.gitconfig"
    print_status "delta-osaka.gitconfig → see cli-themes/delta/README.md"
  else
    print_error "delta sidecar not found"
  fi
fi

# Neovim
if should_install nvim; then
  echo ""
  print_info "Installing Neovim colorscheme..."
  if [[ -f "$SCRIPT_DIR/editor-themes/nvim/colors/osaka.lua" ]]; then
    backup_before_copy "$HOME/.config/nvim/colors/osaka.lua"
    cp "$SCRIPT_DIR/editor-themes/nvim/colors/osaka.lua" "$HOME/.config/nvim/colors/"
    record_install "$HOME/.config/nvim/colors/osaka.lua"
    print_status "Neovim colors/osaka.lua → colorscheme osaka"
  else
    print_error "Neovim colorscheme not found"
  fi
fi

# VS Code / Cursor extension (folder name must be publisher.name-version for reliable discovery)
if should_install vscode; then
  echo ""
  print_info "Installing VS Code / Cursor color theme extension..."
  cleanup_extension_osaka_backups_in_roots
  repair_extensions_json_osaka
  VSC_EXT_SRC="$SCRIPT_DIR/vscode-themes/osaka-night"
  if [[ -d "$VSC_EXT_SRC" ]]; then
    installed_ext=0
    VSC_EXT_VER="0.1.0"
    if [[ -f "$VSC_EXT_SRC/package.json" ]]; then
      _vsc_ver_line=$(grep -m1 '"version"' "$VSC_EXT_SRC/package.json" || true)
      if [[ "$_vsc_ver_line" =~ \"version\"[[:space:]]*:[[:space:]]*\"([^\"]+)\" ]]; then
        VSC_EXT_VER="${BASH_REMATCH[1]}"
      fi
    fi
    VSC_EXT_SLUG="osaka-theme.osaka-night-${VSC_EXT_VER}"

    if [[ -d "$HOME/.vscode/extensions" ]]; then
      if [[ -d "$HOME/.vscode/extensions/osaka-night" ]]; then
        backup_before_copy "$HOME/.vscode/extensions/osaka-night"
        rm -rf "$HOME/.vscode/extensions/osaka-night"
      fi
      backup_before_copy "$HOME/.vscode/extensions/$VSC_EXT_SLUG"
      rm -rf "$HOME/.vscode/extensions/$VSC_EXT_SLUG"
      cp -r "$VSC_EXT_SRC" "$HOME/.vscode/extensions/$VSC_EXT_SLUG"
      record_install "$HOME/.vscode/extensions/$VSC_EXT_SLUG"
      print_status "VS Code → ~/.vscode/extensions/$VSC_EXT_SLUG"
      installed_ext=1
    fi
    if [[ -d "$HOME/.cursor/extensions" ]]; then
      if [[ -d "$HOME/.cursor/extensions/osaka-night" ]]; then
        backup_before_copy "$HOME/.cursor/extensions/osaka-night"
        rm -rf "$HOME/.cursor/extensions/osaka-night"
      fi
      backup_before_copy "$HOME/.cursor/extensions/$VSC_EXT_SLUG"
      rm -rf "$HOME/.cursor/extensions/$VSC_EXT_SLUG"
      cp -r "$VSC_EXT_SRC" "$HOME/.cursor/extensions/$VSC_EXT_SLUG"
      record_install "$HOME/.cursor/extensions/$VSC_EXT_SLUG"
      print_status "Cursor → ~/.cursor/extensions/$VSC_EXT_SLUG"
      installed_ext=1
    fi
    if (( ! installed_ext )); then
      mkdir -p "$HOME/.local/share/osaka-theme"
      _vsc_fallback="$HOME/.local/share/osaka-theme/$VSC_EXT_SLUG"
      backup_before_copy "$_vsc_fallback"
      rm -rf "$_vsc_fallback" "$HOME/.local/share/osaka-theme/vscode-osaka-night" "$HOME/.local/share/osaka-theme/osaka-night"
      cp -r "$VSC_EXT_SRC" "$_vsc_fallback"
      record_install "$_vsc_fallback"
      print_info "No ~/.vscode or ~/.cursor extensions dir; copied to ~/.local/share/osaka-theme/$VSC_EXT_SLUG"
    fi
  else
    print_error "vscode-themes/osaka-night not found"
  fi
fi

if (( BAT_THEME_INSTALLED )) && command -v bat >/dev/null 2>&1; then
  echo ""
  print_info "Rebuilding bat syntax-highlighting cache..."
  if bat cache --build 2>/dev/null; then
    print_status "bat cache rebuilt (theme Osaka)"
  else
    print_info "bat cache --build failed or is unsupported here — run manually if needed"
  fi
fi

write_version_stamp

if [[ "$DO_ACTIVATE" == "1" ]]; then
  echo ""
  print_info "Activating Osaka (gsettings)…"
  if [[ -x "$SCRIPT_DIR/scripts/osaka-theme-set" ]]; then
    "$SCRIPT_DIR/scripts/osaka-theme-set" || print_info "osaka-theme-set reported an error — check gsettings / User Themes"
  else
    print_error "scripts/osaka-theme-set missing or not executable"
  fi
fi

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}   Installation Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo ""
echo -e "1. ${BLUE}Activate (Omarchy-style):${NC} ./scripts/osaka-theme-set"
echo "   Or re-run: ./install.sh -c gnome,wallpapers --activate"
echo ""
echo -e "2. ${BLUE}Wallpaper:${NC} ~/.local/share/backgrounds/osaka-jade-5120x1440.jpg (ultrawide) or osaka-jade-2560x1440.jpg"
echo ""
echo -e "3. ${BLUE}GDM greeter (optional, sudo):${NC} sudo ./scripts/install-gdm.sh"
echo ""
echo -e "4. ${BLUE}Flatpak GTK apps:${NC} flatpak override --user --filesystem=xdg-data/themes:ro"
echo "   and/or: flatpak override --user --env=GTK_THEME=Osaka-Green-Dark-Compact"
echo ""
echo -e "5. ${BLUE}Terminals / rice / CLI / editors:${NC} see README"
echo ""
echo -e "6. ${BLUE}Uninstall user files:${NC} ./install.sh --uninstall"
echo ""
echo -e "${GREEN}Enjoy your Osaka theme!${NC}"
