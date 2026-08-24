# Osaka Night — VS Code / Cursor

Local extension folder (not published to Marketplace). After `./install.sh -c vscode`, the theme is copied using the usual **`publisher.name-version`** directory name so editors pick it up reliably.

**VS Code (OSS):** `~/.vscode/extensions/osaka-theme.osaka-night-<version>/`

**Cursor:** `~/.cursor/extensions/osaka-theme.osaka-night-<version>/`

(`<version>` comes from `package.json`, e.g. `0.1.0`.)

## Cursor: “only Cursor or System” in Settings

Cursor’s **Appearance** / high-level theme control often lists only **Cursor** and **System** (follow OS). That is **not** the full syntax color theme list.

To use **Osaka Night** for the editor:

1. **Ctrl+Shift+P** (Cmd+Shift+P on macOS) → run **Preferences: Color Theme** (not “Appearance” only).
2. Search for **Osaka Night** and select it.

Or set explicitly in **Settings (JSON)**:

```json
"workbench.colorTheme": "Osaka Night"
```

Then **Developer: Reload Window** if the theme does not appear until restart.

## If Osaka Night still does not show

- **Extensions** view → search `@installed` **osaka** — confirm **Osaka Night** is present and not disabled.
- Confirm the folder under `~/.cursor/extensions/` is named `osaka-theme.osaka-night-0.1.0` (or matching version), not a loose `osaka-night` folder only.
- Re-run `./install.sh -c vscode` from this repo after updates.

### Duplicate extension / backup folder bug (fixed in current `install.sh`)

Older installs used `*.osaka-backup.*` **inside** `~/.vscode/extensions` or `~/.cursor/extensions`. Those directories still contain a `package.json`, so the editor registers **two** extensions with the same id (`osaka-theme.osaka-night`) and **color themes can disappear**. Current installers back extension copies up to `~/.local/share/osaka-theme/install-backups/` instead, and `./install.sh -c vscode` prunes stale backup dirs plus repairs `extensions.json`.

If you still see the issue: quit the IDE, remove any `*.osaka-backup.*` folder under those `extensions/` directories, restart, then **Preferences: Color Theme** → Osaka Night.

To install manually, copy this directory to `~/.cursor/extensions/osaka-theme.osaka-night-0.1.0` (match `version` in `package.json`).
