#!/usr/bin/env -S /usr/bin/python3
"""
Regenerate theme artifacts from palette/osaka.yaml.
Writes: Ghostty, Alacritty, Kitty, bat, VS Code workbench colors,
Oh My Posh hexes, Waybar @define-color header.
Requires: PyYAML (Arch: pacman -S python-yaml)

  /usr/bin/python3 scripts/generate-terminal-themes.py
"""
from __future__ import annotations

import sys
import xml.etree.ElementTree as ET
from pathlib import Path

try:
    import yaml
except ImportError as e:  # pragma: no cover
    print("Install PyYAML: pip install pyyaml", file=sys.stderr)
    raise SystemExit(1) from e

REPO = Path(__file__).resolve().parent.parent
PALETTE = REPO / "palette" / "osaka.yaml"


def hx(c: str) -> str:
    c = c.strip()
    if c.startswith("#"):
        return c
    return f"#{c}"


def hx_nohash(c: str) -> str:
    c = c.strip()
    return c[1:] if c.startswith("#") else c


def load_palette() -> dict:
    with open(PALETTE, encoding="utf-8") as f:
        return yaml.safe_load(f)


def write_ghostty(p: dict) -> None:
    n, b = p["normal"], p["bright"]
    out = REPO / "terminal-themes" / "ghostty" / "osaka"
    lines = [
        "# Osaka Night Color Scheme for Ghostty",
        "# A minimalist dark green color palette inspired by a traditional Japanese street scene at night",
        "",
        "# Background and Foreground (Background Neutral #0a0a0a — see docs/osaka-palette.md)",
        f"background = {hx_nohash(p['background'])}",
        f"foreground = {hx_nohash(p['foreground'])}",
        "",
        "# Cursor colors",
        f"cursor-color = {hx_nohash(p['cursor'])}",
        "",
        "# Selection colors",
        f"selection-background = {hx_nohash(p['selection_background'])}",
        f"selection-foreground = {hx_nohash(p['selection_foreground'])}",
        "",
        "# Normal colors (0-7)",
    ]
    for i, c in enumerate(n):
        lines.append(f"palette = {i}={hx_nohash(c)}")
    lines.append("")
    lines.append("# Bright colors (8-15)")
    for i, c in enumerate(b, start=8):
        lines.append(f"palette = {i}={hx_nohash(c)}")
    out.write_text("\n".join(lines).rstrip("\n") + "\n", encoding="utf-8")


def write_alacritty(p: dict) -> None:
    n, b = p["normal"], p["bright"]
    keys_n = ("black", "red", "green", "yellow", "blue", "magenta", "cyan", "white")
    keys_b = keys_n
    ct = hx(p["alacritty_cursor_text"])
    lines = [
        "# Colors (Osaka Night)",
        "# A minimalist dark green color palette inspired by a traditional Japanese street scene at night",
        "",
        "[colors.primary]",
        f"background = '{hx(p['background'])}'",
        f"foreground = '{hx(p['foreground'])}'",
        "",
        "[colors.normal]",
    ]
    for k, c in zip(keys_n, n):
        pad = " " * max(0, 7 - len(k))
        lines.append(f"{k}{pad}= '{hx(c)}'")
    lines.append("")
    lines.append("[colors.bright]")
    for k, c in zip(keys_b, b):
        pad = " " * max(0, 7 - len(k))
        lines.append(f"{k}{pad}= '{hx(c)}'")
    lines.extend(
        [
            "",
            "[colors.cursor]",
            f"text   = '{ct}'",
            f"cursor = '{hx(p['cursor'])}'",
            "",
            "[colors.selection]",
            f"text       = '{hx(p['selection_foreground'])}'",
            f"background = '{hx(p['selection_background'])}'",
            "",
        ]
    )
    out = REPO / "terminal-themes" / "alacritty" / "osaka.toml"
    out.write_text("\n".join(lines), encoding="utf-8")


def write_kitty(p: dict) -> None:
    n, b = p["normal"], p["bright"]
    lines = [
        "# Osaka Night — Kitty",
        "# Palette: docs/osaka-palette.md (Background Neutral for pane)",
        "",
        f"foreground              {hx(p['foreground'])}",
        f"background              {hx(p['background'])}",
        f"selection_foreground    {hx(p['selection_foreground'])}",
        f"selection_background    {hx(p['selection_background'])}",
        f"cursor                  {hx(p['cursor'])}",
        f"cursor_text_color       {hx(p['alacritty_cursor_text'])}",
        "",
        "# Normal (0–7)",
    ]
    for i, c in enumerate(n):
        lines.append(f"color{i}   {hx(c)}")
    lines.append("")
    lines.append("# Bright (8–15)")
    for i, c in enumerate(b, start=8):
        lines.append(f"color{i}   {hx(c)}")
    lines.extend(
        [
            "",
            "# Tabs (optional — uncomment in kitty.conf if using tab_bar)",
            "# tab_bar_background            #152520",
            "# active_tab_background         #1f3a32",
            "# active_tab_foreground         #2dd4bf",
            "# inactive_tab_background       #152520",
            "# inactive_tab_foreground       #4a7c6a",
            "",
        ]
    )
    out = REPO / "terminal-themes" / "kitty" / "osaka.conf"
    out.write_text("\n".join(lines), encoding="utf-8")


def _plist_string_pairs(d: ET.Element, pairs: list[tuple[str, str]]) -> None:
    for key, val in pairs:
        k = ET.SubElement(d, "key")
        k.text = key
        s = ET.SubElement(d, "string")
        s.text = val


def write_bat(p: dict) -> None:
    bat = p["bat"]
    ui = bat["ui"]

    plist = ET.Element("plist", {"version": "1.0"})
    root_d = ET.SubElement(plist, "dict")
    kn = ET.SubElement(root_d, "key")
    kn.text = "name"
    sn = ET.SubElement(root_d, "string")
    sn.text = "Osaka"
    ks = ET.SubElement(root_d, "key")
    ks.text = "settings"
    arr = ET.SubElement(root_d, "array")

    gdict = ET.SubElement(arr, "dict")
    kg = ET.SubElement(gdict, "key")
    kg.text = "settings"
    ginner = ET.SubElement(gdict, "dict")
    _plist_string_pairs(
        ginner,
        [
            ("background", hx(p["background"])),
            ("foreground", hx(p["foreground"])),
            ("caret", hx(p["cursor"])),
            ("lineHighlight", hx(ui["line_highlight"])),
            ("selection", hx(ui["selection"])),
        ],
    )

    for rule in bat["rules"]:
        rd = ET.SubElement(arr, "dict")
        _plist_string_pairs(
            rd,
            [
                ("name", rule["name"]),
                ("scope", rule["scope"]),
            ],
        )
        rk = ET.SubElement(rd, "key")
        rk.text = "settings"
        rs = ET.SubElement(rd, "dict")
        pairs: list[tuple[str, str]] = [("foreground", hx(rule["foreground"]))]
        if rule.get("fontStyle"):
            pairs.append(("fontStyle", rule["fontStyle"]))
        _plist_string_pairs(rs, pairs)

    ET.indent(plist, space="  ")
    rough = ET.tostring(plist, encoding="unicode", xml_declaration=False)
    header = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" '
        '"http://www.apple.com/DTDs/PropertyList-1.0.dtd">\n'
    )
    out = REPO / "cli-themes" / "bat" / "themes" / "Osaka.tmTheme"
    out.write_text(header + rough, encoding="utf-8")


def ui(p: dict) -> dict:
    return p.get("ui") or {}


def write_vscode(p: dict) -> None:
    """Rewrite workbench colors from ui + ANSI; keep existing tokenColors."""
    import json

    path = REPO / "vscode-themes" / "osaka-night" / "themes" / "osaka-night-color-theme.json"
    data = json.loads(path.read_text(encoding="utf-8"))
    u = ui(p)
    n, b = p["normal"], p["bright"]

    def H(key: str) -> str:
        return hx(u[key])

    data["colors"] = {
        "focusBorder": H("accent"),
        "foreground": H("fg_bright"),
        "descriptionForeground": H("fg_light"),
        "errorForeground": H("error"),
        "widget.shadow": "#00000066",
        "editor.background": H("bg_dark"),
        "editor.foreground": H("fg_bright"),
        "editorLineNumber.foreground": H("fg_dark"),
        "editorLineNumber.activeForeground": H("accent"),
        "editor.selectionBackground": H("surface") + "44",
        "editor.inactiveSelectionBackground": H("bg") + "88",
        "editor.selectionHighlightBackground": H("teal") + "33",
        "editorCursor.foreground": H("accent"),
        "editorWhitespace.foreground": H("bg_light") + "88",
        "editorIndentGuide.background": H("bg_light"),
        "editorIndentGuide.activeBackground": H("fg_dark"),
        "editorBracketMatch.background": H("accent") + "33",
        "editorBracketMatch.border": H("accent"),
        "editorGroupHeader.tabsBackground": H("bg"),
        "editorGroup.border": H("fg_dark"),
        "sideBar.background": H("bg"),
        "sideBar.foreground": H("fg_light"),
        "sideBarTitle.foreground": H("accent"),
        "sideBarSectionHeader.foreground": H("fg_bright"),
        "activityBar.background": H("bg"),
        "activityBar.foreground": H("accent"),
        "activityBar.inactiveForeground": H("fg"),
        "statusBar.background": H("surface"),
        "statusBar.foreground": H("fg_bright"),
        "statusBar.debuggingBackground": H("red_shadow"),
        "titleBar.activeBackground": H("surface"),
        "titleBar.activeForeground": H("fg_bright"),
        "titleBar.inactiveBackground": H("bg"),
        "titleBar.inactiveForeground": H("fg"),
        "tab.activeBackground": H("bg_dark"),
        "tab.activeForeground": H("accent"),
        "tab.inactiveBackground": H("bg"),
        "tab.inactiveForeground": H("fg"),
        "panel.background": H("bg"),
        "panel.border": H("fg_dark"),
        "dropdown.background": H("surface"),
        "dropdown.foreground": H("fg_bright"),
        "input.background": H("bg_dark"),
        "input.foreground": H("fg_bright"),
        "input.border": H("fg_dark"),
        "inputOption.activeBorder": H("accent"),
        "list.activeSelectionBackground": H("surface"),
        "list.activeSelectionForeground": H("fg_bright"),
        "list.hoverBackground": H("bg"),
        "list.inactiveSelectionBackground": H("bg"),
        "terminal.background": H("bg_dark"),
        "terminal.foreground": H("fg_bright"),
        "terminalCursor.background": H("bg_dark"),
        "terminalCursor.foreground": H("accent"),
        "terminal.ansiBlack": hx(n[0]),
        "terminal.ansiRed": hx(n[1]),
        "terminal.ansiGreen": hx(n[2]),
        "terminal.ansiYellow": hx(n[3]),
        "terminal.ansiBlue": hx(n[4]),
        "terminal.ansiMagenta": hx(n[5]),
        "terminal.ansiCyan": hx(n[6]),
        "terminal.ansiWhite": hx(n[7]),
        "terminal.ansiBrightBlack": hx(b[0]),
        "terminal.ansiBrightRed": hx(b[1]),
        "terminal.ansiBrightGreen": hx(b[2]),
        "terminal.ansiBrightYellow": hx(b[3]),
        "terminal.ansiBrightBlue": hx(b[4]),
        "terminal.ansiBrightMagenta": hx(b[5]),
        "terminal.ansiBrightCyan": hx(b[6]),
        "terminal.ansiBrightWhite": hx(b[7]),
        "gitDecoration.addedResourceForeground": H("jade"),
        "gitDecoration.modifiedResourceForeground": H("lantern"),
        "gitDecoration.deletedResourceForeground": H("error"),
        "gitDecoration.untrackedResourceForeground": H("accent"),
        "badge.background": H("surface"),
        "badge.foreground": H("fg_bright"),
        "button.background": H("teal"),
        "button.foreground": H("bg_dark"),
        "button.hoverBackground": H("accent"),
    }
    path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")


def write_omp(p: dict) -> None:
    """Replace known Osaka hex literals in Oh My Posh theme from ui tokens."""
    import json

    path = REPO / "terminal-themes" / "oh-my-posh" / "osaka.omp.json"
    text = path.read_text(encoding="utf-8")
    u = ui(p)
    # Map previous/canonical hexes → ui (idempotent if already correct)
    mapping = {
        "#0a1a0f": hx(u["bg_dark"]),
        "#152520": hx(u["bg"]),
        "#1f3a32": hx(u["surface"]),
        "#2d4a3f": hx(u["fg_dark"]),
        "#4a7c6a": hx(u["fg"]),
        "#6ba68a": hx(u["fg_light"]),
        "#8fd4b4": hx(u["fg_bright"]),
        "#2dd4bf": hx(u["accent"]),
        "#10b981": hx(u["jade"]),
        "#14b8a6": hx(u["teal"]),
        "#5eead4": hx(u["glow"]),
        "#f59e0b": hx(u["lantern"]),
        "#fbbf24": hx(u["lantern_bright"]),
        "#6b2d5c": hx(u["purple_shadow"]),
        "#ef4444": hx(u["error"]),
    }
    for old, new in mapping.items():
        text = text.replace(old, new)
    # Validate JSON still parses
    json.loads(text)
    path.write_text(text if text.endswith("\n") else text + "\n", encoding="utf-8")


def write_waybar_defines(p: dict) -> None:
    """Refresh @define-color header in Waybar style from ui tokens."""
    path = REPO / "app-themes" / "waybar" / "style.css"
    text = path.read_text(encoding="utf-8")
    u = ui(p)
    header = f"""/* Osaka Night — Waybar
 * Palette: docs/osaka-palette.md (generated from palette/osaka.yaml)
 * Merge into your config: "style": "~/.config/waybar/style.css" or @import from a wrapper.
 */

@define-color bg_dark      {hx(u['bg_dark'])};
@define-color bg            {hx(u['bg'])};
@define-color surface       {hx(u['surface'])};
@define-color fg_muted      {hx(u['fg'])};
@define-color fg            {hx(u['fg_light'])};
@define-color fg_bright     {hx(u['fg_bright'])};
@define-color emerald       {hx(u['accent'])};
@define-color jade          {hx(u['jade'])};
@define-color teal          {hx(u['teal'])};
@define-color lantern       {hx(u['lantern'])};
@define-color error         {hx(u['error'])};
"""
    # Drop old header through first blank line after last @define-color error
    import re

    rest = re.sub(
        r"(?s)^/\*.*?\*/\s*(?:@define-color[^\n]+\n)+\n?",
        "",
        text,
        count=1,
    )
    path.write_text(header + "\n" + rest.lstrip("\n"), encoding="utf-8")


def main() -> None:
    p = load_palette()
    if not p.get("ui"):
        print("palette/osaka.yaml missing ui: block", file=sys.stderr)
        raise SystemExit(1)
    write_ghostty(p)
    write_alacritty(p)
    write_kitty(p)
    write_bat(p)
    write_vscode(p)
    write_omp(p)
    write_waybar_defines(p)
    print(
        "Wrote ghostty, alacritty, kitty, bat, vscode, omp, waybar from",
        PALETTE.relative_to(REPO),
    )


if __name__ == "__main__":
    main()
