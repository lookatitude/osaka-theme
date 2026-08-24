# Rofi — Osaka Night

## Install

`./install.sh -c rofi` copies `osaka.rasi` to `~/.config/rofi/osaka.rasi`.

## Wayland

On Wayland compositors (Sway, Hyprland, etc.), use a **Wayland-enabled** Rofi build (commonly packaged as `rofi-wayland`) so the launcher runs as a layer-shell surface instead of XWayland. Install the package your distro provides, then use the same `-theme osaka` flags.

## Launch

```bash
rofi -show drun -theme osaka
# or full path:
rofi -show drun -theme ~/.config/rofi/osaka.rasi
```

Add to Hyprland/i3/Sway binds as preferred.

## Fonts

The theme references **JetBrainsMono Nerd Font**; swap the `font:` lines in `osaka.rasi` if you use Fira Code or Meslo.
