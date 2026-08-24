#!/usr/bin/env bash
# Osaka GDM (login screen) theme installer — opt-in, requires root.
# Builds a gnome-shell-theme.gresource from stock Shell CSS + themes/gdm overlay
# and the 5120x1440 ultrawide wallpaper (cover-fitted per monitor).

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
GDM_THEME_DIR="$REPO_ROOT/themes/gdm"
OSAKA_SHELL_DIR="$REPO_ROOT/themes/gnome/Osaka-Green-Dark-Compact/gnome-shell"
OSAKA_SHELL_CSS="$OSAKA_SHELL_DIR/gnome-shell.css"
WALLPAPER="$REPO_ROOT/wallpapers/osaka-jade-5120x1440.jpg"
OVERLAY_CSS="$GDM_THEME_DIR/gnome-shell.css"

SHELL_GRESOURCE="/usr/share/gnome-shell/gnome-shell-theme.gresource"
DEFAULT_GRESOURCE="${SHELL_GRESOURCE}.default"
CUSTOM_IDENTITY="custom-theme"

print_status() { echo -e "${GREEN}[✓]${NC} $1"; }
print_error() { echo -e "${RED}[✗]${NC} $1" >&2; }
print_info() { echo -e "${YELLOW}[!]${NC} $1"; }

usage() {
  cat <<EOF
Usage: sudo $0 [--rollback]

Install Osaka GDM greeter theme (background + login CSS overlay).

  --rollback   Restore stock gnome-shell-theme.gresource from .default backup
  -h, --help   Show this help

Requires: root, gresource, glib-compile-resources
Does not run from ./install.sh — this is an advanced, opt-in system change.
EOF
}

need_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    print_error "Missing required command: $1"
    exit 1
  fi
}

is_custom_gresource() {
  local file="$1"
  [[ -f "$file" ]] || return 1
  gresource list "$file" 2>/dev/null | grep -q "/org/gnome/shell/theme/${CUSTOM_IDENTITY}"
}

is_stock_gresource() {
  local file="$1"
  [[ -f "$file" ]] || return 1
  if is_custom_gresource "$file"; then
    return 1
  fi
  gresource list "$file" 2>/dev/null | grep -Eq '/org/gnome/shell/theme/gnome-shell(-dark)?\.css'
}

extract_theme() {
  local gresource_file="$1"
  local dest_shell="$2"
  local resource filename filepath

  rm -rf "$dest_shell"
  mkdir -p "$dest_shell"

  while IFS= read -r resource; do
    [[ -n "$resource" ]] || continue
    filename="${resource#/org/gnome/shell/theme/}"
    filepath="$dest_shell/$filename"
    mkdir -p "$(dirname "$filepath")"
    gresource extract "$gresource_file" "$resource" >"$filepath"
  done < <(gresource list "$gresource_file")
}

append_overlay() {
  local css_file="$1"
  local overlay="$2"
  if [[ -f "$css_file" ]]; then
    {
      echo ""
      echo "/* ---- Osaka GDM overlay ---- */"
      cat "$overlay"
    } >>"$css_file"
  fi
}

build_gresource() {
  local work="$1"
  local shell_dir="$work/gnome-shell"
  local xml="$work/gnome-shell-theme.gresource.xml"
  local out="$work/gnome-shell-theme.gresource"
  local source_gresource="$2"

  extract_theme "$source_gresource" "$shell_dir"

  # Match session lock: use the same Osaka Shell CSS User Themes loads, plus assets.
  if [[ ! -f "$OSAKA_SHELL_CSS" ]]; then
    print_error "Missing Osaka Shell theme: $OSAKA_SHELL_CSS"
    exit 1
  fi
  mkdir -p "$shell_dir/assets"
  if [[ -d "$OSAKA_SHELL_DIR/assets" ]]; then
    cp -a "$OSAKA_SHELL_DIR/assets/." "$shell_dir/assets/"
  fi
  cp -f "$OSAKA_SHELL_CSS" "$shell_dir/gnome-shell.css"
  cp -f "$OSAKA_SHELL_CSS" "$shell_dir/gnome-shell-dark.css"
  # Greeter is dark; keep light/HC as Osaka too so GDM never falls back to stock chrome
  cp -f "$OSAKA_SHELL_CSS" "$shell_dir/gnome-shell-light.css"
  cp -f "$OSAKA_SHELL_CSS" "$shell_dir/gnome-shell-high-contrast.css"

  append_overlay "$shell_dir/gnome-shell.css" "$OVERLAY_CSS"
  append_overlay "$shell_dir/gnome-shell-dark.css" "$OVERLAY_CSS"
  append_overlay "$shell_dir/gnome-shell-light.css" "$OVERLAY_CSS"
  append_overlay "$shell_dir/gnome-shell-high-contrast.css" "$OVERLAY_CSS"

  # Greeter aliases used by some distros
  cp -f "$shell_dir/gnome-shell.css" "$shell_dir/gdm.css"
  cp -f "$shell_dir/gnome-shell.css" "$shell_dir/gdm3.css"

  cp -f "$WALLPAPER" "$shell_dir/background"
  : >"$shell_dir/$CUSTOM_IDENTITY"

  {
    echo '<?xml version="1.0" encoding="UTF-8"?>'
    echo '<gresources>'
    echo ' <gresource prefix="/org/gnome/shell/theme">'
    find="$([ -x /usr/bin/find ] && echo /usr/bin/find || echo find)"
    "$find" "$shell_dir" -type f -printf '%P\n' | sort | while IFS= read -r f; do
      echo "  <file>$f</file>"
    done
    echo ' </gresource>'
    echo '</gresources>'
  } >"$xml"

  # Prefer system glib tools over Homebrew when both exist
  local compile
  if [[ -x /usr/bin/glib-compile-resources ]]; then
    compile=/usr/bin/glib-compile-resources
  else
    compile="$(command -v glib-compile-resources)"
  fi

  "$compile" --sourcedir "$shell_dir" --target "$out" "$xml"
  echo "$out"
}

do_rollback() {
  if [[ ! -f "$DEFAULT_GRESOURCE" ]]; then
    print_error "No backup at $DEFAULT_GRESOURCE — nothing to restore"
    exit 1
  fi
  cp -f "$DEFAULT_GRESOURCE" "$SHELL_GRESOURCE"
  print_status "Restored stock theme from $DEFAULT_GRESOURCE"
  print_info "Log out or reboot (or restart gdm) to see the stock greeter again."
  echo -e "  ${BLUE}sudo systemctl restart gdm${NC}  # ends graphical sessions"
}

do_install() {
  if [[ ! -f "$OVERLAY_CSS" ]]; then
    print_error "Missing overlay: $OVERLAY_CSS"
    exit 1
  fi
  if [[ ! -f "$OSAKA_SHELL_CSS" ]]; then
    print_error "Missing Osaka Shell theme: $OSAKA_SHELL_CSS"
    exit 1
  fi
  if [[ ! -f "$WALLPAPER" ]]; then
    print_error "Missing wallpaper: $WALLPAPER"
    print_info "Generate sized wallpapers under wallpapers/ first."
    exit 1
  fi
  if [[ ! -f "$SHELL_GRESOURCE" ]]; then
    print_error "Stock gresource not found: $SHELL_GRESOURCE"
    exit 1
  fi

  local source="$SHELL_GRESOURCE"
  if [[ -f "$DEFAULT_GRESOURCE" ]]; then
    source="$DEFAULT_GRESOURCE"
    print_info "Using stock backup as build base: $DEFAULT_GRESOURCE"
  elif is_stock_gresource "$SHELL_GRESOURCE"; then
    cp -f "$SHELL_GRESOURCE" "$DEFAULT_GRESOURCE"
    print_status "Backed up stock theme → $DEFAULT_GRESOURCE"
    source="$DEFAULT_GRESOURCE"
  elif is_custom_gresource "$SHELL_GRESOURCE"; then
    print_error "Current gresource is already custom and no .default backup exists."
    print_info "Restore stock gnome-shell from your package manager, then re-run."
    exit 1
  else
    print_error "Unrecognized gnome-shell-theme.gresource; aborting."
    exit 1
  fi

  local work built
  work="$(mktemp -d /tmp/osaka-gdm.XXXXXX)"
  # shellcheck disable=SC2064
  trap "rm -rf '$work'" EXIT

  print_info "Building Osaka GDM gresource…"
  built="$(build_gresource "$work" "$source")"

  cp -f "$built" "$SHELL_GRESOURCE"
  print_status "Installed $SHELL_GRESOURCE"

  if gresource list "$SHELL_GRESOURCE" | grep -q "/org/gnome/shell/theme/background" \
    && gresource list "$SHELL_GRESOURCE" | grep -q "/org/gnome/shell/theme/${CUSTOM_IDENTITY}"; then
    print_status "Verified: background + ${CUSTOM_IDENTITY} present"
  else
    print_error "Install finished but verification failed — consider --rollback"
    exit 1
  fi

  echo ""
  print_status "Osaka GDM theme installed."
  cat <<EOF

Dual-screen: wallpaper is 5120×1440 (ultrawide primary). Each monitor uses the
same image with background-size: cover (secondary 16:9 gets a center crop).

Rollback:
  sudo $0 --rollback
  # or: sudo cp -f $DEFAULT_GRESOURCE $SHELL_GRESOURCE

Apply greeter changes: log out, or reboot, or:
  sudo systemctl restart gdm  # ends all graphical sessions

Note: gnome-shell / gdm package upgrades may overwrite the gresource; re-run this script after upgrades.
EOF
}

main() {
  case "${1:-}" in
    -h|--help)
      usage
      exit 0
      ;;
    --rollback)
      if [[ "$(id -u)" -ne 0 ]]; then
        print_error "Run as root: sudo $0 --rollback"
        exit 1
      fi
      need_cmd gresource
      do_rollback
      exit 0
      ;;
    "")
      ;;
    *)
      print_error "Unknown option: $1"
      usage
      exit 1
      ;;
  esac

  if [[ "$(id -u)" -ne 0 ]]; then
    print_error "Run as root: sudo $0"
    exit 1
  fi

  need_cmd gresource
  need_cmd find
  if [[ ! -x /usr/bin/glib-compile-resources ]] && ! command -v glib-compile-resources >/dev/null 2>&1; then
    print_error "Missing glib-compile-resources (install glib2)"
    exit 1
  fi

  do_install
}

main "$@"
