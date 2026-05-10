# Osaka Theme Package

A complete theme package for GNOME and compatible environments, with a minimalist dark green palette inspired by a traditional Japanese street scene at night.

## Contents

- **GNOME / GTK** — GTK 2/3/4, GNOME Shell, Metacity, Cinnamon, Xfwm assets (`Osaka-Green-Dark-Compact`)
- **Terminal themes** — [Ghostty](https://ghostty.org/), [Alacritty](https://github.com/alacritty/alacritty), [Oh My Posh](https://ohmyposh.dev/)
- **Wallpapers** — Osaka-themed background(s)
- **Documentation** — Color reference in [`docs/osaka-palette.md`](docs/osaka-palette.md), layout in [`docs/REPOSITORY_LAYOUT.md`](docs/REPOSITORY_LAYOUT.md)

**Not bundled in git:** font files (see [Fonts](#fonts)). **Optional peers:** the GTK theme’s [`index.theme`](themes/gnome/Osaka-Green-Dark-Compact/index.theme) references **Tela-circle-dark** (icons) and **Vimix-dark** (cursors). Install those separately if you want the suggested look; Osaka does not ship them.

**GDM / login screen:** not automated yet — see [`docs/gdm.md`](docs/gdm.md).

## Development & contributing

- **[DEVELOPMENT.md](DEVELOPMENT.md)** — Edit loop, `dev-sync.sh`, GitHub / fonts notes  
- **[CONTRIBUTING.md](CONTRIBUTING.md)** — How to contribute and add new ports  
- **[docs/REPOSITORY_LAYOUT.md](docs/REPOSITORY_LAYOUT.md)** — Folder conventions  

## Installation

### Quick install

```bash
git clone https://github.com/<you>/osaka-theme.git
cd osaka-theme
chmod +x install.sh
./install.sh
```

### Install selected components

```bash
./install.sh -c gnome,ghostty
COMPONENTS=wallpapers,docs ./install.sh
INSTALL_FONTS=0 ./install.sh          # never copy fonts (e.g. Nerd Fonts already installed)
```

See `./install.sh --help` for `COMPONENTS`, `INSTALL_FONTS`, and labels like `terminals` (Ghostty + Alacritty + Oh My Posh).

The script installs to **user directories only** (never run as root): themes under `~/.themes` or `~/.local/share/themes`, terminal configs under `~/.config/…`, wallpapers and docs as described in `--help`.

### Fonts

This repository **does not track** `fonts/` (clone size and licensing). Recommended:

1. Install [Nerd Fonts](https://www.nerdfonts.com/) (e.g. Fira Code, Meslo LGS) via your package manager or upstream archives, **or**
2. Keep a local `fonts/` directory next to the repo and run `./install.sh` with `INSTALL_FONTS=auto` (default): fonts copy only if `fonts/` exists, **or**
3. Use a **GitHub Release** asset that bundles fonts, if you publish one.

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
- **Oh My Posh:** point `init` at `osaka.omp.json`  

## Color palette

See **[docs/osaka-palette.md](docs/osaka-palette.md)**. Terminals use **Background Neutral** (`#0a0a0a`) for panes by design; green-tinted **Background Dark** (`#0a1a0f`) is used for broader UI (GTK, wallpapers).

## Requirements

- GNOME or another GTK-based desktop for the full GTK theme  
- Optional: Ghostty, Alacritty, Oh My Posh  
- `fc-cache` if installing fonts locally  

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

## Package structure

```
osaka-theme/
├── LICENSE                  # GNU GPLv3 (full text)
├── NOTICE                   # Third-party / upstream credits
├── install.sh
├── README.md
├── themes/
│   ├── gnome/Osaka-Green-Dark-Compact/
│   └── gdm/                 # reserved — see docs/gdm.md
├── terminal-themes/
│   ├── ghostty/osaka
│   ├── alacritty/osaka.toml
│   └── oh-my-posh/osaka.omp.json
├── wallpapers/
├── docs/
│   ├── osaka-palette.md
│   ├── REPOSITORY_LAYOUT.md
│   └── gdm.md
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
