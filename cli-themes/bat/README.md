# bat — Osaka Night

1. `./install.sh -c bat` copies `cli-themes/bat/themes/Osaka.tmTheme` to `~/.config/bat/themes/Osaka.tmTheme`. Existing files are saved as `Osaka.tmTheme.osaka-backup.TIMESTAMP` unless `OSAKA_INSTALL_FORCE=1`.
2. **Theme cache** — `install.sh` runs `bat cache --build` when `bat` is on your PATH. For manual installs or failures, rebuild once after copying the theme:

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
