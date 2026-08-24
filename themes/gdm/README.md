# GDM / greeter assets

Login-screen overlay for GNOME’s greeter (`gnome-shell-theme.gresource`).

| File | Role |
|------|------|
| [`gnome-shell.css`](gnome-shell.css) | Wallpaper-only overlay (cover fit). Chrome comes from the Osaka Shell theme. |

Wallpaper is **not** stored here: [`scripts/install-gdm.sh`](../../scripts/install-gdm.sh) embeds [`wallpapers/osaka-jade-5120x1440.jpg`](../../wallpapers/osaka-jade-5120x1440.jpg) as `background` in the gresource.

## Dual monitors

GDM applies **one** image to every monitor with `background-size: cover`. The master is **5120×1440** (ultrawide primary). A secondary 16:9 display gets a center crop of the same image.

## Install

```bash
sudo ./scripts/install-gdm.sh
```

Not part of `./install.sh` (user-only). See [`docs/gdm.md`](../../docs/gdm.md) for risks, rollback, and upgrade notes.
