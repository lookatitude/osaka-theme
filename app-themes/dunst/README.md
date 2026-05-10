# Dunst — Osaka Night

`./install.sh -c dunst` copies `dunstrc` to `~/.config/dunst/dunstrc` (overwrites).

If you already use Dunst, **back up** `~/.config/dunst/dunstrc` first, then merge any `[experimental]` / per-app rules from your backup.

Restart Dunst after changes (`killall dunst && dunst &` or systemd user unit).

Adjust `font =` if you do not have JetBrainsMono Nerd Font installed.
