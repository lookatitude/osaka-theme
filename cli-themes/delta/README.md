# delta — Osaka Night

delta uses **bat**’s **Osaka** syntax theme — install bat assets first (`./install.sh -c bat`), then run **`bat cache --build`** so `syntax-theme = Osaka` resolves.

After `./install.sh -c delta`, enable the feature bundle:

```bash
git config --global include.path ~/.config/osaka-theme/delta-osaka.gitconfig
git config --global delta.features osaka
```

Or edit `~/.gitconfig` manually with `[include]` and `[delta] features = osaka`. If you already use **delta features**, append `osaka` to the comma list instead of replacing.

The bundled file defines **only** `[delta "osaka"]` so it merges cleanly.
