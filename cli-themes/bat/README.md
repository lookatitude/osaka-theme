# bat — Osaka Night

1. `./install.sh -c bat` copies `themes/Osaka.tmTheme` to `~/.config/bat/themes/Osaka.tmTheme`.
2. **Rebuild bat’s cache** so the theme is registered (required once after install or theme changes):

```bash
bat cache --build
```

3. In `~/.config/bat/config` or `BAT_CONFIG_PATH`:

```
--theme=Osaka
```

Or:

```bash
export BAT_THEME=Osaka
```

Verify:

```bash
bat --list-themes | grep -i osaka
bat --theme=Osaka /etc/os-release
```

The plist `<string>` name is **Osaka**, matching `delta`’s `syntax-theme = Osaka`.
