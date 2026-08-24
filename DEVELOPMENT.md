# Developing Osaka Theme

## Layout

| Path | Purpose |
|------|---------|
| `themes/gnome/Osaka-Green-Dark-Compact/` | GTK 2/3/4 + Metacity + GNOME Shell assets installed to `~/.themes/` |
| `themes/gnome/.../gnome-shell/gnome-shell.css` | Shell stylesheet (**marked generated** in-file; edit here unless you adopt upstream SCSS later) |
| `docs/osaka-palette.md` | Canonical palette — prefer aligning new CSS with these tokens |
| `palette/osaka.yaml` | Machine palette (`ui:` + terminal ANSI); regenerate ports with the script below |

## Palette generator

After editing `palette/osaka.yaml`:

```bash
/usr/bin/python3 scripts/generate-terminal-themes.py   # needs python-yaml
```

Regenerates Ghostty, Alacritty, Kitty, bat, VS Code workbench colors, Oh My Posh hexes, and Waybar `@define-color` headers. GTK/Shell CSS remain hand-edited (sync `gtk-dark.css` from `gtk.css` after edits).

Activate a live session with `./scripts/osaka-theme-set` (or `./install.sh --activate`).

## GTK palette sync checklist

When editing GTK 3/4 CSS under `themes/gnome/Osaka-Green-Dark-Compact/`:

1. **Named colors** — Keep `@define-color accent_color`, `window_bg_color`, `view_bg_color`, `headerbar_*`, `card_*`, and fg pairs aligned with [`docs/osaka-palette.md`](docs/osaka-palette.md) (Emerald `#2dd4bf`, Background `#152520` / `#0a1a0f`, Surface `#1f3a32`, foreground `#8fd4b4`). Avoid reintroducing Material greens (`#66BB6A`, `#81C995`) or flat `#212121` neutrals in GTK CSS.
2. **No SCSS in shipped CSS** — Do not leave `:root { $blue_1; … }` or other preprocessor placeholders in `gtk.css`; GTK parses CSS only.
3. **Ripples and selections** — Accent-tinted `rgba(...)` ripples should use Emerald RGB (`45, 212, 191`), not legacy green RGB.
4. **Cross-check Shell** — After GTK edits, compare accents against [`gnome-shell/gnome-shell.css`](themes/gnome/Osaka-Green-Dark-Compact/gnome-shell/gnome-shell.css) so apps and Shell feel consistent.
5. **Verify** — `./scripts/dev-sync.sh`, then `GTK_DEBUG=interactive gtk4-demo` or any GTK4 app with Tweaks theme set to `Osaka-Green-Dark-Compact`.

## Optimize / tighten the theme

1. **Palette vs. Shell panel** — The Shell top bar uses palette-aligned RGBA (`rgba(10, 26, 15, …)` / `#152520`-family corners). When changing wallpaper intensity, tweak panel alpha if contrast feels off.
2. **Accents** — Primary Shell accents map to **Emerald** (`#2dd4bf`) from `docs/osaka-palette.md`; keep new widgets on that story where contrast allows.
3. **Blur My Shell** — Semi-transparent panel backgrounds interact badly with panel blur on GNOME 50+. Prefer turning **panel blur off** for this theme (`blur-my-shell` → panel blur `false`), or raise panel opacity so the seam is less visible.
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

### Fonts (current policy)

**`fonts/` is gitignored.** Clones stay small; users install [Nerd Fonts](https://www.nerdfonts.com/) themselves or unpack an optional release tarball that includes fonts. Locally you can keep a `fonts/` tree for `./install.sh`; `INSTALL_FONTS=auto` copies fonts only when that directory exists.

Alternatives if you fork this repo: Git LFS for `fonts/**`, or attach fonts only to **GitHub Releases**.

## Full install on another machine

Clone the repo, then either `./install.sh`, `./install.sh -c gnome`, or sync only the GNOME theme:

```bash
cp -r themes/gnome/Osaka-Green-Dark-Compact ~/.themes/
gsettings set org.gnome.desktop.interface gtk-theme 'Osaka-Green-Dark-Compact'
```

Shell theme (with User Themes extension):

```bash
gsettings set org.gnome.shell.extensions.user-theme name 'Osaka-Green-Dark-Compact'
```
