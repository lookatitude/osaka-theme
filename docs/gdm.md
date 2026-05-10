# GDM (login screen) theming

Osaka does **not** yet ship an automated GDM theme install. GNOME’s login greeter is loaded from system packages (`gdm`, `gnome-shell`) and updates can overwrite manual changes. Treat any login-screen customization as **advanced** and **distribution-specific**.

## Why this is fragile

- GDM uses its own `gnome-shell` stylesheet baked into `gnome-shell-theme.gresource` (path varies by distro).
- Replacing or overlaying that resource requires root, a matching GNOME version, and often rebuilding `gresource` after upgrades.
- Wayland/X11 and GNOME major versions change Shell internals; CSS that works on one release may need tweaks on the next.

## Recommended phased approach

1. **Document and match visually first** — Align greeter colors mentally with [`osaka-palette.md`](osaka-palette.md); optional wallpaper via distro settings where supported.
2. **Research your distro’s method** — Fedora, Arch, and Debian/Ubuntu families differ (paths, `update-alternatives`, AUR helpers, etc.). Prefer upstream wiki steps for your OS.
3. **Artifacts in-repo (future)** — When validated, add minimal CSS under `themes/gdm/` and an **opt-in** `scripts/install-gdm.sh` that:
   - Requires `sudo`
   - Backs up the stock resource
   - Prints exact rollback commands

Until that exists, do **not** assume `install.sh` configures GDM.

## Blur-related note

If you use semi-transparent panels or overlays on the session desktop, **Blur My Shell** (and similar extensions) can interact poorly with blurred regions on GNOME 50+. For the Shell theme shipped in this repo, see [`DEVELOPMENT.md`](../DEVELOPMENT.md) for panel opacity notes.
