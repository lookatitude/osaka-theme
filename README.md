# Osaka Theme Package

Omarchy-style unified theming for **GNOME Shell** — one palette, sharp chrome, and a single activate command — with a minimalist dark green look inspired by a traditional Japanese street scene at night.

Desktop shell stays **GNOME** (not Hyprland). Optional Wayland rice ports (Waybar, Rofi, …) are included for people who already run those tools.

## Contents

- **GNOME / GTK** — GTK 2/3/4, GNOME Shell, Metacity, Cinnamon, Xfwm assets (`Osaka-Green-Dark-Compact`)
- **Terminals** — [Ghostty](https://ghostty.org/), [Alacritty](https://github.com/alacritty/alacritty), [Kitty](https://sw.kovidgoyal.net/kitty/), [Oh My Posh](https://ohmyposh.dev/)
- **Wayland rice apps** — [Waybar](https://github.com/Alexays/Waybar), [Rofi](https://github.com/davatorium/rofi) (Wayland build), [Dunst](https://dunst-project.org/), [SwayNC](https://github.com/ErikReider/SwayNotificationCenter), [wlogout](https://github.com/ArtsyMacaw/wlogout)
- **CLI** — [btop](https://github.com/aristocratos/btop), [fastfetch](https://github.com/fastfetch-cli/fastfetch), [bat](https://github.com/sharkdp/bat), [delta](https://github.com/dandavison/delta)
- **Editors** — [Neovim](https://neovim.io/) colorscheme, [VS Code](https://code.visualstudio.com/) / [Cursor](https://cursor.com/) color theme (local extension folder)
- **Wallpapers** — Dual-screen sized assets (5120×1440 ultrawide + 2560×1440)
- **Documentation** — [`docs/osaka-palette.md`](docs/osaka-palette.md), [`docs/REPOSITORY_LAYOUT.md`](docs/REPOSITORY_LAYOUT.md), [`docs/osaka-omarchy-gap-analysis.html`](docs/osaka-omarchy-gap-analysis.html)

**Not bundled in git:** font files (see [Fonts](#fonts)). **Optional peers:** the GTK theme’s [`index.theme`](themes/gnome/Osaka-Green-Dark-Compact/index.theme) references **Tela-circle-dark** (icons) and **Vimix-dark** (cursors). Install those separately if you want the suggested look; Osaka does not ship them.

**GDM / login screen:** opt-in system install — `sudo ./scripts/install-gdm.sh` (see [`docs/gdm.md`](docs/gdm.md)).

## Development & contributing

- **[DEVELOPMENT.md](DEVELOPMENT.md)** — Edit loop, `dev-sync.sh`, GitHub / fonts notes  
- **[CONTRIBUTING.md](CONTRIBUTING.md)** — How to contribute and add new ports  
- **[docs/osaka-omarchy-gap-analysis.html](docs/osaka-omarchy-gap-analysis.html)** — Gap audit vs Omarchy-style unified theming on GNOME  
- **[docs/REPOSITORY_LAYOUT.md](docs/REPOSITORY_LAYOUT.md)** — Folder conventions  

## Installation

### Quick install (any GNOME machine)

```bash
git clone https://github.com/lookatitude/osaka-theme.git
cd osaka-theme
chmod +x install.sh scripts/osaka-theme-set scripts/install-gdm.sh
./install.sh -c gnome,wallpapers --activate
# optional greeter:
# sudo ./scripts/install-gdm.sh
```

Or copy then activate in two steps:

```bash
./install.sh
./scripts/osaka-theme-set
```

`osaka-theme-set` applies GTK theme, dark color-scheme, wallpaper (prefers `osaka-jade-5120x1440.jpg`), and Shell user-theme when the User Themes extension is available. Pass `--gdm` to also run the greeter installer (sudo).

By default, **`install.sh` backs up** any existing file or directory it would overwrite (same path with suffix `.osaka-backup.YYYYMMDD-HHMMSS`). Set **`OSAKA_INSTALL_FORCE=1`** to skip backups. A version stamp is written to `~/.local/share/osaka-theme/version`. Uninstall user copies with `./install.sh --uninstall` (does not touch the GDM gresource).

**VS Code / Cursor extensions:** backups never live next to the live extension under `extensions/` (that used to register a *second* copy of the same extension id and hide themes). They go under `~/.local/share/osaka-theme/install-backups/` instead; `./install.sh -c vscode` also prunes old `*.osaka-backup.*` folders from `extensions/` and repairs `extensions.json`.

### Flatpak GTK apps

Flatpak sandboxes do not see `~/.themes` by default:

```bash
flatpak override --user --filesystem=xdg-data/themes:ro
# and/or force the theme name:
flatpak override --user --env=GTK_THEME=Osaka-Green-Dark-Compact
```

Install the theme under `~/.local/share/themes` (or symlink from `~/.themes`) so Flatpak can read it.

### Install selected components

```bash
./install.sh -c gnome,ghostty
./install.sh -c gnome,wallpapers --activate
COMPONENTS=wallpapers,docs ./install.sh
INSTALL_FONTS=0 ./install.sh          # never copy fonts (e.g. Nerd Fonts already installed)
OSAKA_INSTALL_FORCE=1 ./install.sh    # overwrite without timestamped backups
./install.sh --uninstall              # remove tracked user install paths
```

See `./install.sh --help` for `COMPONENTS`, `INSTALL_FONTS`, `OSAKA_INSTALL_FORCE`, `--activate`, and shortcuts:

- **`terminals`** — Ghostty + Alacritty + Oh My Posh  
- **`rice`** (aliases **`hypr`**, **`wayland`**) — Kitty, Waybar, Rofi, Dunst, SwayNC, wlogout, btop, fastfetch, bat, delta, Neovim, VS Code/Cursor extension  

The script installs to **user directories only** (never run as root): GTK themes, everything under `~/.config/…`, wallpapers, docs, and optional VS Code/Cursor extension folders as described in `--help`.

```bash
./install.sh -c rice              # rice app configs only
./install.sh                      # full package (GNOME + terminals + rice extras + fonts if present + wallpapers + docs)
```

### Fonts

This repository **does not track** `fonts/` (clone size and licensing). Recommended:

1. Install [Nerd Fonts](https://www.nerdfonts.com/) (e.g. Fira Code, Meslo LGS) via your package manager or upstream archives, **or**
2. Keep a local `fonts/` directory next to the repo and run `./install.sh` with `INSTALL_FONTS=auto` (default): fonts copy only if `fonts/` exists, **or**
3. Use a **GitHub Release** asset that bundles fonts, if you publish one.

### Recommended font stack

Ports reference **JetBrainsMono Nerd Font** most often (Waybar, Dunst, Rofi). Good alternatives with the same icon coverage: **Fira Code Nerd Font**, **MesloLGS Nerd Font Mono**, or any [Nerd Fonts](https://www.nerdfonts.com/) variant you prefer—then adjust `font-family` / `font =` lines in those configs if needed.

### Manual installation

#### GNOME theme

```bash
cp -r themes/gnome/Osaka-Green-Dark-Compact ~/.themes/
# or
cp -r themes/gnome/Osaka-Green-Dark-Compact ~/.local/share/themes/
```

#### Terminal themes

**Ghostty:**

```bash
mkdir -p ~/.config/ghostty/themes
cp terminal-themes/ghostty/osaka ~/.config/ghostty/themes/
# In ~/.config/ghostty/config: theme = osaka
```

**Alacritty:**

```bash
cp terminal-themes/alacritty/osaka.toml ~/.config/alacritty/
# Import in alacritty.toml — see Alacritty docs
```

**Oh My Posh:**

```bash
cp terminal-themes/oh-my-posh/osaka.omp.json ~/.config/oh-my-posh/
eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/osaka.omp.json)"
```

#### Wallpapers

```bash
cp wallpapers/osaka-jade-bg-2.jpg ~/.local/share/backgrounds/
```

## Activation

### GNOME

**GNOME Tweaks:** Appearance → Themes → Applications → **Osaka-Green-Dark-Compact**

**Command line:**

```bash
gsettings set org.gnome.desktop.interface gtk-theme 'Osaka-Green-Dark-Compact'
gsettings set org.gnome.shell.extensions.user-theme name 'Osaka-Green-Dark-Compact'   # requires User Themes extension
```

### Wallpaper

```bash
gsettings set org.gnome.desktop.background picture-uri "file://$HOME/.local/share/backgrounds/osaka-jade-bg-2.jpg"
```

### Terminals

- **Ghostty:** `theme = osaka` in config  
- **Alacritty:** `import` the installed `osaka.toml`  
- **Kitty:** `include osaka.conf` in `kitty.conf` (see [`terminal-themes/kitty/README.md`](terminal-themes/kitty/README.md))  
- **Oh My Posh:** point `init` at `osaka.omp.json`  

### Wayland stack (after `./install.sh -c rice` or selecting individual apps)

Point each program at the files under `~/.config/…` (see `app-themes/*/README.md` for details): **Waybar** `style.css`, **Rofi** `osaka.rasi`, **Dunst** `dunstrc`, **SwayNC** `style.css`, **wlogout** `style.css` + `layout`.

### CLI & editors

- **btop:** `color_theme = osaka` in `btop.conf`  
- **fastfetch:** `fastfetch --config ~/.config/fastfetch/osaka.jsonc`  
- **bat:** `--theme=Osaka` (theme file installed by `./install.sh -c bat`)  
- **delta:** include `~/.config/osaka-theme/delta-osaka.gitconfig` and set `delta.features` — see [`cli-themes/delta/README.md`](cli-themes/delta/README.md)  
- **Neovim:** `colorscheme osaka`  
- **VS Code / Cursor:** **Ctrl+Shift+P** → **Preferences: Color Theme** → **Osaka Night** (Cursor’s Settings “Appearance” may only show Cursor/System; that is separate from the color theme list). Extension installs to `~/.cursor/extensions/osaka-theme.osaka-night-<version>/` — then **Developer: Reload Window** if needed.  

## Color palette

See **[docs/osaka-palette.md](docs/osaka-palette.md)**. Terminals use **Background Neutral** (`#0a0a0a`) for panes by design; green-tinted **Background Dark** (`#0a1a0f`) is used for broader UI (GTK, wallpapers).

## Requirements

- **GTK:** GNOME or another GTK-based desktop for the full GTK theme  
- **Optional:** any of Ghostty, Kitty, Alacritty, Waybar, Rofi, Dunst, SwayNC, wlogout, btop, fastfetch, bat, delta, Neovim, VS Code/Cursor — install only what you use (`./install.sh -c …`).  
- **`fc-cache`** if installing fonts locally  

## Troubleshooting

### Theme not appearing in Tweaks

Confirm the theme directory exists, permissions are readable, and Tweaks was restarted. Try toggling the GTK theme or re-logging.

### Fonts not listed

```bash
fc-cache -fv ~/.local/share/fonts
fc-list | grep -i "fira\|meslo"
```

### Terminal themes

Verify paths, restart the terminal, and check config syntax for your app version.

### bat shows “Unknown theme 'Osaka'”

Run **`bat cache --build`** after installing `~/.config/bat/themes/Osaka.tmTheme`, then `bat --list-themes` should list **Osaka** (see [`cli-themes/bat/README.md`](cli-themes/bat/README.md)).

## Package structure

```
osaka-theme/
├── LICENSE
├── NOTICE
├── install.sh
├── README.md
├── themes/gnome/…, themes/gdm/
├── terminal-themes/        # ghostty, alacritty, kitty, oh-my-posh
├── app-themes/             # waybar, rofi, dunst, swaync, wlogout
├── cli-themes/             # btop, fastfetch, bat, delta
├── editor-themes/nvim/     # colors/osaka.lua
├── vscode-themes/osaka-night/
├── wallpapers/
├── docs/
└── scripts/dev-sync.sh
```

(`fonts/` may exist locally; it is ignored by git.)

## License

- **Repository:** GNU General Public License v3 — see [LICENSE](LICENSE).  
- **GTK theme package:** also [themes/gnome/Osaka-Green-Dark-Compact/COPYING](themes/gnome/Osaka-Green-Dark-Compact/COPYING).  
- **Upstream lineage:** Orchis / Omarchy — see [NOTICE](NOTICE).  
- **Fonts** from Nerd Fonts or vendors: their respective licenses when installed separately.

## Credits

Osaka draws inspiration from traditional Japanese street scenes at night — glowing wisteria and warm lantern light. GTK theme lineage: Orchis / Omarchy (see NOTICE).
