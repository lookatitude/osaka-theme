# Waybar — Osaka Night

## Install (with `./install.sh -c waybar`)

Copies `style.css` to `~/.config/waybar/style.css`. Existing files are backed up with a `.osaka-backup.TIMESTAMP` suffix unless `OSAKA_INSTALL_FORCE=1`.

Also installs [`examples/waybar/config.jsonc`](../../examples/waybar/config.jsonc) as `~/.config/waybar/config.osaka.example.jsonc` (always refreshed from the repo). **Merge** fields into your real `config` / `config.jsonc`; the installer does not replace your live config.

## Manual setup

1. Copy `style.css` to `~/.config/waybar/style.css`.
2. Optionally copy `examples/waybar/config.jsonc` as a starting layout (Hyprland workspaces preset).
3. In `~/.config/waybar/config` or `config.jsonc`, set:

```json
"style": "~/.config/waybar/style.css"
```

4. Restart Waybar (or your compositor session).

## Customizing modules

This stylesheet only defines colors and workspace/button styling. Your **module list** (clock format, network interface, etc.) stays in your own `config` / `config.jsonc`. Adjust padding or `#custom-*` rules if you use custom modules with specific names.
