# Repository layout

Conventions for Osaka ports (terminals, Wayland UI, CLI tools, editors).

| Path | Purpose |
|------|---------|
| [`themes/gnome/Osaka-Green-Dark-Compact/`](../themes/gnome/Osaka-Green-Dark-Compact/) | GTK 2/3/4, GNOME Shell, Metacity, Cinnamon, xfwm |
| [`themes/gdm/`](../themes/gdm/) | Reserved for GDM/greeter ([`gdm.md`](gdm.md)) |
| [`terminal-themes/<app>/`](../terminal-themes/) | Ghostty, Alacritty, **Kitty**, Oh My Posh |
| [`app-themes/<app>/`](../app-themes/) | Waybar, Rofi, Dunst, SwayNC, wlogout |
| [`cli-themes/<app>/`](../cli-themes/) | btop, fastfetch, bat (`themes/*.tmTheme`), delta (`delta-osaka.gitconfig`) |
| [`editor-themes/nvim/`](../editor-themes/nvim/) | Neovim `colors/osaka.lua` |
| [`vscode-themes/osaka-night/`](../vscode-themes/osaka-night/) | VS Code / Cursor color theme (folder extension) |
| [`wallpapers/`](../wallpapers/) | Background images |
| [`docs/osaka-palette.md`](osaka-palette.md) | Canonical hex values |
| [`scripts/dev-sync.sh`](../scripts/dev-sync.sh) | GNOME theme → `~/.themes` |

**Fonts** are gitignored; see root README.

## Installer shortcuts

| Shortcut | Expands to |
|----------|------------|
| `terminals` | ghostty, alacritty, omp |
| `rice`, `hypr`, `wayland` | kitty, waybar, rofi, dunst, swaync, wlogout, btop, fastfetch, bat, delta, nvim, vscode |

## Adding a new port

1. Follow [`osaka-palette.md`](osaka-palette.md).  
2. Place files under the directory group above; wire **`install.sh`** with a new `should_install` branch if the target should be part of `all` / `rice`.  
3. Document activation in root [`README.md`](../README.md).

Markdown stays the single source of truth for palette hex values unless you add generated manifests later.
