# GDM (login screen) theming

Osaka ships an **opt-in** greeter install under [`themes/gdm/`](../themes/gdm/) and [`scripts/install-gdm.sh`](../scripts/install-gdm.sh). It is **not** run by `./install.sh` (user directories only). Treat login-screen changes as **advanced** and **distribution-specific**.

Validated against **Arch + GNOME Shell / GDM 50** (`/usr/share/gnome-shell/gnome-shell-theme.gresource`).

Session activation (GTK + wallpaper) is separate: `./scripts/osaka-theme-set`. Greeter styling still needs this sudo path.

## Dual-screen wallpaper

GDM paints **one** background on every monitor (`#lockDialogGroup`, `background-size: cover`). There is no true per-monitor wallpaper. Session `gsettings` likewise uses one image with zoom/cover on multi-monitor setups.

| Asset | Size | Use |
|-------|------|-----|
| [`wallpapers/osaka-jade-5120x1440.jpg`](../wallpapers/osaka-jade-5120x1440.jpg) | 5120×1440 | GDM + ultrawide primary / `osaka-theme-set` default |
| [`wallpapers/osaka-jade-2560x1440.jpg`](../wallpapers/osaka-jade-2560x1440.jpg) | 2560×1440 | 16:9 session wallpaper |
| [`wallpapers/osaka-jade-bg-2.jpg`](../wallpapers/osaka-jade-bg-2.jpg) | 3072×1536 | Source art |

Install embeds the **5120×1440** image. On a 16:9 secondary, cover shows a sensible center crop (house / login-friendly dark zone).

## Install

```bash
# After ./install.sh -c gnome,wallpapers (and optional ./scripts/osaka-theme-set):
sudo ./scripts/install-gdm.sh

# Or from the activator:
./scripts/osaka-theme-set --gdm
```

What it does:

1. Backs up stock theme once to `gnome-shell-theme.gresource.default` (if unmodified)
2. Extracts stock CSS, appends [`themes/gdm/gnome-shell.css`](../themes/gdm/gnome-shell.css)
3. Embeds the ultrawide wallpaper as `background`
4. Compiles and installs over `/usr/share/gnome-shell/gnome-shell-theme.gresource`

Then **log out**, reboot, or `sudo systemctl restart gdm` (ends graphical sessions) to see the greeter.

### After package upgrades

Updates to `gnome-shell` / `gdm` often restore the stock gresource. Re-run:

```bash
sudo ./scripts/install-gdm.sh
```

### Rollback

```bash
sudo ./scripts/install-gdm.sh --rollback
# or:
sudo cp -f /usr/share/gnome-shell/gnome-shell-theme.gresource.default \
           /usr/share/gnome-shell/gnome-shell-theme.gresource
```

`./install.sh --uninstall` does **not** roll back GDM.

## Why this is fragile

- GDM’s stylesheet lives in a system `gresource`; upgrades overwrite it.
- Needs root and a matching GNOME major version; CSS selectors can drift between releases.
- Wayland/X11 and greeter internals differ by distro (Ubuntu may use alternate gresource paths — this script targets the Arch/standard Shell path).

## Blur-related note

If you use semi-transparent panels or overlays on the session desktop, **Blur My Shell** (and similar extensions) can interact poorly with blurred regions on GNOME 50+. For the Shell theme shipped in this repo, see [`DEVELOPMENT.md`](../DEVELOPMENT.md) for panel opacity notes.
