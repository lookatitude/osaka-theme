# Developing Osaka Theme

## Layout

| Path | Purpose |
|------|---------|
| `themes/gnome/Osaka-Green-Dark-Compact/` | GTK 2/3/4 + Metacity + GNOME Shell assets installed to `~/.themes/` |
| `themes/gnome/.../gnome-shell/gnome-shell.css` | Shell stylesheet (**marked generated** in-file; edit here unless you adopt upstream SCSS later) |
| `docs/osaka-palette.md` | Canonical palette — prefer aligning new CSS with these tokens |

## Optimize / tighten the theme

1. **Palette vs. Shell panel** — `docs/osaka-palette.md` uses forest greens (`#0a1a0f`, `#152520`, …) but `gnome-shell.css` still uses generic neutrals in places (e.g. `#panel` uses `rgba(0, 0, 0, 0.65)`, panel corners `#212121`). Replacing those with palette-based rgba values improves consistency and pairs better with wallpapers.
2. **Accent drift** — Focus/highlight greens like `#66BB6A` are Material-style; consider mapping accents to **Emerald / Jade** from the palette for a single visual story.
3. **Blur My Shell** — Semi-transparent panel backgrounds interact badly with panel blur on GNOME 50+. Either keep panel blur off for this theme (`blur-my-shell` panel blur `false`) or raise panel opacity so the seam is less visible.
4. **Regeneration** — If you ever rebuild from Orchis/Omarchy upstream, keep a **patch file** or fork notes so your Osaka edits are reproducible; the checked-in CSS will be overwritten by a full upstream sync.

## Edit → test loop

1. Change files under `themes/gnome/Osaka-Green-Dark-Compact/` (e.g. `gnome-shell/gnome-shell.css`, `gtk-4.0/gtk.css`, assets).
2. Sync into the live theme directory:
   ```bash
   chmod +x scripts/dev-sync.sh   # once
   ./scripts/dev-sync.sh
   ```
   Or set `THEME_DIR` if you install elsewhere:
   ```bash
   THEME_DIR="$HOME/.local/share/themes" ./scripts/dev-sync.sh
   ```
3. **GNOME Shell** — Apply Shell theme in **Extensions → User Themes** if needed. **Wayland:** log out and back in to reliably reload `gnome-shell.css`. (Hot reload is limited.)
4. **GTK** — Toggle application theme in **Tweaks** or run `gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita'` then back to `Osaka-Green-Dark-Compact`. For widgets:  
   `GTK_DEBUG=interactive gtk4-demo` (or any GTK4 app) opens the GTK inspector.

## Export to GitHub

### Initialize (once)

```bash
cd ~/.config/osaka-theme
git init
git add .
git commit -m "Initial import of Osaka theme package"
```

Create an empty repo on GitHub, then:

```bash
git remote add origin https://github.com/YOU/osaka-theme.git
git branch -M main
git push -u origin main
```

### Large files (~241 MB fonts)

Bundling `fonts/` makes clones slow and can hit GitHub limits without **Git LFS**. Options:

- **Ship fonts via Git LFS** (track `fonts/**`), or  
- **Omit `fonts/` from git** — add `fonts/` to `.gitignore`, document in README that users install [Nerd Fonts](https://www.nerdfonts.com/) separately, or attach a release `.tar.gz` with fonts under GitHub Releases.

Pick one strategy before the first `git push`.

## Full install on another machine

Clone the repo, then either `./install.sh` or sync only the GNOME theme:

```bash
cp -r themes/gnome/Osaka-Green-Dark-Compact ~/.themes/
gsettings set org.gnome.desktop.interface gtk-theme 'Osaka-Green-Dark-Compact'
```

Shell theme (with User Themes extension):

```bash
gsettings set org.gnome.shell.extensions.user-theme name 'Osaka-Green-Dark-Compact'
```
