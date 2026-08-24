# Repository layout

Conventions for Osaka ports (terminals, Wayland UI, CLI tools, editors).

| Path | Purpose |
|------|---------|
| [`themes/gnome/Osaka-Green-Dark-Compact/`](../themes/gnome/Osaka-Green-Dark-Compact/) | GTK 2/3/4, GNOME Shell, Metacity, Cinnamon, xfwm |
| [`themes/gdm/`](../themes/gdm/) | GDM greeter CSS overlay ([`gdm.md`](gdm.md), `scripts/install-gdm.sh`) |
| [`terminal-themes/<app>/`](../terminal-themes/) | Ghostty, Alacritty, **Kitty**, Oh My Posh |
| [`app-themes/<app>/`](../app-themes/) | Waybar, Rofi, Dunst, SwayNC, wlogout |
| [`cli-themes/<app>/`](../cli-themes/) | btop, fastfetch, bat (`themes/*.tmTheme`), delta (`delta-osaka.gitconfig`) |
| [`editor-themes/nvim/`](../editor-themes/nvim/) | Neovim `colors/osaka.lua` |
| [`vscode-themes/osaka-night/`](../vscode-themes/osaka-night/) | VS Code / Cursor color theme (folder extension) |
| [`wallpapers/`](../wallpapers/) | Background images |
| [`docs/osaka-palette.md`](osaka-palette.md) | Human-readable palette narrative |
| [`palette/osaka.yaml`](../palette/osaka.yaml) | Machine-readable source for Ghostty, Alacritty, Kitty, bat (`scripts/generate-terminal-themes.py`) |
| [`scripts/dev-sync.sh`](../scripts/dev-sync.sh) | GNOME theme → `~/.themes` |
| [`scripts/osaka-theme-set`](../scripts/osaka-theme-set) | Activate GTK / wallpaper / Shell user-theme (Omarchy-style) |
| [`scripts/install-gdm.sh`](../scripts/install-gdm.sh) | Opt-in GDM gresource (requires sudo) |
| [`scripts/generate-terminal-themes.py`](../scripts/generate-terminal-themes.py) | Regenerate terminals, bat, VS Code colors, OMP, Waybar defines from `palette/osaka.yaml` |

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

Terminal and bat hex values are generated from [`palette/osaka.yaml`](../palette/osaka.yaml); keep [`osaka-palette.md`](osaka-palette.md) aligned when you change that file.
