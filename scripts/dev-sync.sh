#!/usr/bin/env bash
# Copy the Osaka GNOME theme from this repo into your active themes directory.
# Run after editing CSS/assets under themes/gnome/Osaka-Green-Dark-Compact/

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$ROOT/themes/gnome/Osaka-Green-Dark-Compact"

if [[ ! -d "$SRC" ]]; then
  echo "Missing theme source: $SRC" >&2
  exit 1
fi

THEME_DIR="${THEME_DIR:-}"
if [[ -z "${THEME_DIR}" ]]; then
  if [[ -d "${HOME}/.themes" ]]; then
    THEME_DIR="${HOME}/.themes"
  else
    THEME_DIR="${HOME}/.local/share/themes"
  fi
fi

mkdir -p "${THEME_DIR}"
DEST="${THEME_DIR}/Osaka-Green-Dark-Compact"

rsync -a --delete "${SRC}/" "${DEST}/"

echo "[ok] Synced Osaka-Green-Dark-Compact → ${DEST}"

if command -v notify-send >/dev/null 2>&1; then
  notify-send "Osaka theme" "Synced to ${DEST}" 2>/dev/null || true
fi

echo ""
echo "Reload the Shell theme: log out and back in (Wayland), or restart GNOME Shell."
echo "GTK apps: close/reopen or switch theme in Tweaks and back to force a reload."
