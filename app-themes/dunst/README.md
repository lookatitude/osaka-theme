# Dunst — Osaka Night

`./install.sh -c dunst` copies `dunstrc` to `~/.config/dunst/dunstrc`. Existing configs are backed up as `dunstrc.osaka-backup.TIMESTAMP` unless `OSAKA_INSTALL_FORCE=1`.

If you already use Dunst, merge any `[experimental]` / per-app rules from your backup after install.

## Geometry (modern Dunst)

The checked-in config prefers **`width` / `height` / `origin` / `offset`** over legacy **`geometry =`**. Dunst 1.9+ expects the new keys; older builds may still read `geometry` — a commented legacy line is left in `dunstrc` if you need to uncomment it.

Restart Dunst after changes (`killall dunst && dunst &` or systemd user unit).

Adjust `font =` if you do not have JetBrainsMono Nerd Font installed.
