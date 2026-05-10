# Release checklist (maintainers)

Use this when tagging a version for GitHub.

1. **Changelog** — Summarize GNOME palette tweaks, new ports, doc changes.
2. **Tag** — Semantic version (e.g. `v1.0.0`): `git tag -a v1.0.0 -m "..."`.
3. **Artifacts (optional)** — Attach a `.tar.gz` that includes optional **`fonts/`** for users who want a single download (fonts remain gitignored in the default clone).
4. **Screenshots** — Add or refresh images under [`screenshots/`](../screenshots/) and link them from [`README.md`](../README.md).
5. **Verify** — `./install.sh --help`, `./install.sh -c gnome` on a clean clone without local `fonts/`.

GitHub **Issues** benefit from template hints: GNOME version, Wayland vs X11, User Themes / Blur My Shell enabled or not.
