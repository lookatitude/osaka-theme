# SwayNC — Osaka Night

Copies `style.css` to `~/.config/swaync/style.css`.

Ensure `~/.config/swaync/config.json` references this stylesheet (many setups use `"style-path"` or default lookup — check `man swaync` / upstream docs for your version).

Reload:

```bash
swaync-client reload-config
# or restart the systemd user service / process.
```

If some selectors do not apply, your swaync build may use different class names — compare with `/etc/xdg/swaync/style.css` on your system and adjust.
