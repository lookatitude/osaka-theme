# Waybar — Osaka Night

## Install (with `./install.sh -c waybar`)

Copies `style.css` to `~/.config/waybar/style.css` (overwrites). Back up your file first if needed.

## Manual setup

1. Copy `style.css` to `~/.config/waybar/style.css`.
2. In `~/.config/waybar/config` or `config.jsonc`, set:

```json
"style": "~/.config/waybar/style.css"
```

3. Restart Waybar (or your compositor session).

## Customizing modules

This stylesheet only defines colors and workspace/button styling. Your **module list** (clock format, network interface, etc.) stays in your own `config` / `config.jsonc`. Adjust padding or `#custom-*` rules if you use custom modules with specific names.
