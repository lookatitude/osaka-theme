# Contributing

Thanks for improving Osaka. This repo mixes **GPLv3** GTK/Shell assets with small config ports (terminals, prompts). Keep changes focused and palette-aligned.

## Before you change visuals

1. Read [`docs/osaka-palette.md`](docs/osaka-palette.md) and [`docs/REPOSITORY_LAYOUT.md`](docs/REPOSITORY_LAYOUT.md).
2. For GNOME Shell/GTK, edit under [`themes/gnome/Osaka-Green-Dark-Compact/`](themes/gnome/Osaka-Green-Dark-Compact/), then run [`scripts/dev-sync.sh`](scripts/dev-sync.sh) and test on your session (Wayland may require re-login for Shell CSS).
3. Do **not** drop generated intermediates without source unless the repo already does — see [`DEVELOPMENT.md`](DEVELOPMENT.md) on upstream regeneration.

## Adding a port (new app)

1. Create `terminal-themes/<app>/` (or another folder documented in REPOSITORY_LAYOUT).
2. Match hex values to the palette; document neutral vs green-tinted backgrounds like existing terminals.
3. Update [`README.md`](README.md) with install/activation steps.
4. Run **`shellcheck`** on any new bash you add; CI runs it on `install.sh` and `scripts/dev-sync.sh`.

## Pull requests

- Describe what you changed and how you verified it (GNOME version, Wayland/X11 if relevant).
- Mention **User Themes** / **Blur My Shell** if Shell appearance is involved.

## Releases (maintainers)

See [`docs/RELEASE.md`](docs/RELEASE.md).
