# Fastfetch — Osaka Night

Run:

```bash
fastfetch --config ~/.config/fastfetch/osaka.jsonc
```

Install copies `osaka.jsonc` to `~/.config/fastfetch/osaka.jsonc`. Either:

- invoke with `--config` as above, or
- symlink `config.jsonc` → `osaka.jsonc`, or
- merge the `"display"."color"` block into your existing preset.

Palette-driven ANSI colors use your **terminal** theme (e.g. Kitty/Ghostty Osaka); the JSON sets label/output emphasis to emerald/jade/bright fg.
