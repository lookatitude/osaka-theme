# SwayNC — Osaka Night

The repo ships **two** stylesheets:

| File | Use |
|------|-----|
| `style-gtk4.css` | **Default** — installed as `~/.config/swaync/style.css` (GTK4 / current SwayNC on Arch and most rolling distros). |
| `style-gtk3.css` | **Alternate** — copied to `~/.config/swaync/style-gtk3.css`. If controls look unthemed, try replacing `style.css` with this file (or symlink). |

`./install.sh -c swaync` installs both. Existing targets are backed up with `.osaka-backup.TIMESTAMP` unless `OSAKA_INSTALL_FORCE=1`.

Ensure `~/.config/swaync/config.json` loads your stylesheet (`style-path` or default lookup — check `man swaync` / upstream docs for your version).

Reload:

```bash
swaync-client reload-config
# or restart the systemd user service / process.
```

If some selectors do not apply, compare with `/etc/xdg/swaync/style.css` on your system and adjust.
