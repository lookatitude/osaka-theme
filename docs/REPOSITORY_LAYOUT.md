# Repository layout

Conventions for adding new Osaka ports (terminals, editors, greeters, etc.).

| Path | Purpose |
|------|---------|
| [`themes/gnome/Osaka-Green-Dark-Compact/`](../themes/gnome/Osaka-Green-Dark-Compact/) | GTK 2/3/4, GNOME Shell, Metacity, Cinnamon, xfwm assets |
| [`themes/gdm/`](../themes/gdm/) | Reserved for future GDM/greeter-specific sources (see [`gdm.md`](gdm.md)) |
| [`terminal-themes/<app>/`](../terminal-themes/) | One subdirectory per app (`ghostty`, `alacritty`, `oh-my-posh`, …) |
| [`wallpapers/`](../wallpapers/) | Background images |
| [`docs/osaka-palette.md`](osaka-palette.md) | Canonical palette — align new ports with these hex values |
| [`scripts/dev-sync.sh`](../scripts/dev-sync.sh) | Copy GNOME theme to `~/.themes` or `~/.local/share/themes` after edits |

**Fonts** are intentionally **not** tracked in git (see root [`README.md`](../README.md)). Users install [Nerd Fonts](https://www.nerdfonts.com/) or a release bundle.

## Adding a new port

1. Read **Usage Notes** and color tables in [`osaka-palette.md`](osaka-palette.md).
2. Add a file under the appropriate `terminal-themes/<app>/` or new top-level folder if it is not a terminal.
3. Prefer **Background Neutral** (`#0a0a0a`) for terminal panes unless the target is UI chrome (then use **Background Dark** `#0a1a0f` / **Background** `#152520` as documented).
4. Document activation in [`README.md`](../README.md) and mention any optional peer packages (icons, cursors).

There is no separate machine-readable palette file; **markdown in `docs/` stays canonical** to avoid drift until automated extraction is worth it.
