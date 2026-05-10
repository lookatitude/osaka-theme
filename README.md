# Osaka Theme Package

A complete theme package for GNOME desktop environments, featuring a minimalist dark green color palette inspired by a traditional Japanese street scene at night.

## Contents

This package includes:

- **GNOME Theme**: Complete GTK 2/3/4 theme with GNOME Shell support
- **Terminal Themes**: Configurations for Ghostty, Alacritty, and Oh-My-Posh
- **Fonts**: FiraCode Nerd Font and MesloLGS Nerd Font Mono
- **Wallpapers**: Osaka-themed wallpapers
- **Documentation**: Complete color palette reference

## Development & GitHub

To iterate on the theme locally, sync to `~/.themes`, and publish to GitHub, see **[DEVELOPMENT.md](DEVELOPMENT.md)** (`scripts/dev-sync.sh`, reload workflow, and repo sizing notes for bundled fonts).

## Installation

### Quick Install

1. Extract the package:
   ```bash
   tar -xzf osaka-theme.tar.gz
   cd osaka-theme
   ```

2. Run the installation script:
   ```bash
   ./install.sh
   ```

The script will automatically:
- Install the GNOME theme to `~/.themes/` or `~/.local/share/themes/`
- Install terminal themes to their respective config directories
- Install fonts to `~/.local/share/fonts/` and refresh the font cache
- Install wallpapers to `~/.local/share/backgrounds/` and `~/Pictures/wallpapers/`
- Copy documentation to `~/.local/share/osaka-theme/`

### Manual Installation

If you prefer to install components manually:

#### GNOME Theme

```bash
cp -r themes/gnome/Osaka-Green-Dark-Compact ~/.themes/
# or
cp -r themes/gnome/Osaka-Green-Dark-Compact ~/.local/share/themes/
```

#### Terminal Themes

**Ghostty:**
```bash
mkdir -p ~/.config/ghostty/themes
cp terminal-themes/ghostty/osaka ~/.config/ghostty/themes/
# Add to ~/.config/ghostty/config: theme = osaka
```

**Alacritty:**
```bash
cp terminal-themes/alacritty/osaka.toml ~/.config/alacritty/
# Import in your alacritty config
```

**Oh-My-Posh:**
```bash
cp terminal-themes/oh-my-posh/osaka.omp.json ~/.config/oh-my-posh/
# Use: oh-my-posh init zsh --config ~/.config/oh-my-posh/osaka.omp.json
```

#### Fonts

```bash
# FiraCode Nerd Font
cp fonts/fira-code/*.ttf ~/.local/share/fonts/

# MesloLGS Nerd Font
cp -r fonts/meslolgs/MesloLGS\ Nerd\ Font\ Mono ~/.local/share/fonts/

# Refresh font cache
fc-cache -fv ~/.local/share/fonts
```

#### Wallpapers

```bash
cp wallpapers/osaka-jade-bg-2.jpg ~/.local/share/backgrounds/
cp wallpapers/osaka-jade-bg-2.jpg ~/Pictures/wallpapers/
```

## Activation

### GNOME Theme

**Using GNOME Tweaks:**
1. Install GNOME Tweaks: `sudo apt install gnome-tweaks` (or equivalent)
2. Open GNOME Tweaks
3. Go to **Appearance** > **Themes** > **Applications**
4. Select **Osaka-Green-Dark-Compact**

**Using Command Line:**
```bash
# GTK Theme
gsettings set org.gnome.desktop.interface gtk-theme 'Osaka-Green-Dark-Compact'

# GNOME Shell Theme (if applicable)
gsettings set org.gnome.shell.extensions.user-theme name 'Osaka-Green-Dark-Compact'
```

### Wallpaper

**Using GUI:**
- Right-click on desktop > **Change Background**
- Navigate to `~/.local/share/backgrounds/osaka-jade-bg-2.jpg`

**Using Command Line:**
```bash
gsettings set org.gnome.desktop.background picture-uri "file://$HOME/.local/share/backgrounds/osaka-jade-bg-2.jpg"
```

### Terminal Themes

**Ghostty:**
Add to `~/.config/ghostty/config`:
```
theme = osaka
```

**Alacritty:**
Import in your `~/.config/alacritty/alacritty.toml`:
```toml
import = ["~/.config/alacritty/osaka.toml"]
```

**Oh-My-Posh:**
Add to your shell config (e.g., `~/.zshrc`):
```bash
eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/osaka.omp.json)"
```

## Color Palette

The Osaka theme uses a minimalist dark green color palette. See `docs/osaka-palette.md` for complete color definitions and usage guidelines.

### Key Colors

- **Background Dark**: `#0a1a0f` - Main backgrounds
- **Foreground Bright**: `#8fd4b4` - Primary text
- **Emerald**: `#2dd4bf` - Primary accent
- **Jade**: `#10b981` - Secondary accent
- **Lantern**: `#f59e0b` - Warm highlight

## Requirements

- GNOME desktop environment (or compatible GTK-based desktop)
- Terminal applications: Ghostty, Alacritty, or Oh-My-Posh (optional)
- Font cache utility: `fc-cache` (usually included with fontconfig)

## Troubleshooting

### Theme not appearing in GNOME Tweaks

1. Ensure the theme is in the correct location:
   - `~/.themes/` (user themes)
   - `~/.local/share/themes/` (user themes, alternative)
   - `/usr/share/themes/` (system themes, requires root)

2. Restart GNOME Tweaks or log out and back in

3. Check theme permissions:
   ```bash
   ls -la ~/.themes/Osaka-Green-Dark-Compact
   ```

### Fonts not appearing

1. Refresh the font cache:
   ```bash
   fc-cache -fv ~/.local/share/fonts
   ```

2. Restart applications to see new fonts

3. Verify fonts are installed:
   ```bash
   fc-list | grep -i "fira\|meslo"
   ```

### Terminal themes not working

1. Ensure config files are in the correct locations
2. Check file permissions
3. Restart terminal applications
4. Verify syntax in config files

## Package Structure

```
osaka-theme/
├── install.sh              # Installation script
├── README.md               # This file
├── themes/
│   └── gnome/
│       └── Osaka-Green-Dark-Compact/
├── terminal-themes/
│   ├── ghostty/
│   │   └── osaka
│   ├── alacritty/
│   │   └── osaka.toml
│   └── oh-my-posh/
│       └── osaka.omp.json
├── wallpapers/
│   └── osaka-jade-bg-2.jpg
├── fonts/
│   ├── fira-code/
│   └── meslolgs/
└── docs/
    └── osaka-palette.md
```

## License

Please refer to the individual component licenses:
- GNOME theme: Check `themes/gnome/Osaka-Green-Dark-Compact/COPYING`
- Fonts: Check respective font licenses
- Terminal themes: See individual theme files

## Support

For issues, questions, or contributions, please refer to the documentation in `docs/osaka-palette.md` for color reference and theme details.

## Credits

Osaka theme inspired by traditional Japanese street scenes at night, featuring glowing wisteria and warm lantern light.

