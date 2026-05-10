# bat — Osaka Night

1. `./install.sh -c bat` copies `themes/Osaka.tmTheme` to `~/.config/bat/themes/Osaka.tmTheme`.
2. In `~/.config/bat/config` or `BAT_CONFIG_PATH`:

```
--theme=Osaka
```

Or once:

```bash
export BAT_THEME=Osaka
```

Verify:

```bash
bat --list-themes | grep -i osaka
```

The plist `<string>` name is **Osaka**, matching `delta`’s `syntax-theme = Osaka`. Use `--theme=Osaka`.
