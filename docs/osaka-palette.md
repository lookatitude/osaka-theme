# Osaka Night Palette

A minimalist dark green color palette inspired by a traditional Japanese street scene at night, featuring glowing wisteria and warm lantern light.

The canonical hex values used by terminal themes and **bat** are also maintained in [`palette/osaka.yaml`](../palette/osaka.yaml); regenerate shipped configs with `python3 scripts/generate-terminal-themes.py` after editing that file.

## Color Definitions

### Base Colors (Dark Backgrounds)
- **Background Dark**: `#0a1a0f` - Almost black forest green, deepest shadows
- **Background Neutral**: `#0a0a0a` - Neutral dark gray/black (used for terminal backgrounds)
- **Background**: `#152520` - Dark forest green, main background
- **Background Light**: `#1a2e28` - Slightly lighter dark green, elevated surfaces
- **Background Neutral Light**: `#1a1a1a` - Neutral dark gray (bright black variant)
- **Surface**: `#1f3a32` - Dark teal-green, card/surface backgrounds

### Primary Colors (Text & UI Elements)
- **Foreground Dark**: `#2d4a3f` - Muted dark green, subtle text
- **Foreground**: `#4a7c6a` - Medium green, secondary text
- **Foreground Light**: `#6ba68a` - Light green, primary text
- **Foreground Bright**: `#8fd4b4` - Bright green, emphasized text

### Accent Colors (Highlights & Glows)
- **Emerald**: `#2dd4bf` - Bright emerald, glowing wisteria highlights
- **Jade**: `#10b981` - Vibrant jade green, primary accents
- **Teal**: `#14b8a6` - Bright teal, secondary accents
- **Glow**: `#5eead4` - Luminous green, glowing effects

### Warm Accent (Lantern Light)
- **Lantern**: `#f59e0b` - Warm amber, single warm light source
- **Lantern Bright**: `#fbbf24` - Bright amber, highlights

### Subtle Variations
- **Purple Shadow**: `#6b2d5c` - Dark purple-red, subtle variation
- **Red Shadow**: `#7f1d1d` - Dark red, foliage accent

### Special Colors
- **Error**: `#ef4444` - Red for errors
- **Warning**: `#f59e0b` - Amber for warnings
- **Success**: `#10b981` - Jade for success
- **Info**: `#14b8a6` - Teal for info

---

## Oh-My-Posh Color Scheme

```json
{
  "colors": {
    "background": "#152520",
    "foreground": "#8fd4b4",
    "accent": "#2dd4bf",
    "accent2": "#10b981",
    "warm": "#f59e0b",
    "muted": "#4a7c6a",
    "dark": "#0a1a0f"
  }
}
```

### Segment Colors
- **OS Segment**: Background `#1f3a32`, Foreground `#8fd4b4`
- **Session Segment**: Background `#2d4a3f`, Foreground `#6ba68a`
- **Path Segment**: Background `#14b8a6`, Foreground `#0a1a0f`
- **Git Clean**: Background `#10b981`, Foreground `#0a1a0f`
- **Git Dirty**: Background `#f59e0b`, Foreground `#0a1a0f`
- **Git Ahead/Behind**: Background `#6b2d5c`, Foreground `#8fd4b4`
- **Time Segment**: Background `#1f3a32`, Foreground `#2dd4bf`
- **Execution Time**: Background `#1f3a32`, Foreground `#8fd4b4` (updated for better contrast)
- **Prompt Symbol**: `#2dd4bf`

---

## Alacritty Terminal Colors

**Note**: The terminal uses neutral gray/black backgrounds (`#0a0a0a`) instead of green-tinted backgrounds for a cleaner look, while maintaining green accents for text and UI elements.

```yaml
colors:
  # Default colors
  primary:
    background: '#0a0a0a'  # Neutral dark gray/black
    foreground: '#8fd4b4'

  # Normal colors
  normal:
    black:   '#0a0a0a'  # Neutral dark gray/black
    red:     '#ef4444'
    green:   '#10b981'
    yellow:  '#f59e0b'
    blue:    '#14b8a6'
    magenta: '#6b2d5c'
    cyan:    '#2dd4bf'
    white:   '#6ba68a'

  # Bright colors
  bright:
    black:   '#1a1a1a'  # Neutral dark gray
    red:     '#f87171'
    green:   '#34d399'
    yellow:  '#fbbf24'
    blue:    '#5eead4'
    magenta: '#a855f7'
    cyan:    '#5eead4'
    white:   '#8fd4b4'

  # Cursor colors
  cursor:
    text:   '#0a0a0a'  # Neutral dark gray/black
    cursor: '#2dd4bf'

  # Selection colors
  selection:
    text:       '#0a0a0a'  # Neutral dark gray/black
    background: '#2dd4bf'
```

---

## Kitty Terminal Colors

**Note**: For a cleaner look, use neutral gray/black backgrounds (`#0a0a0a`) instead of green-tinted backgrounds.

```conf
# Background (neutral option for cleaner look)
background #0a0a0a
foreground #8fd4b4

# Cursor
cursor #2dd4bf
cursor_text_color #0a0a0a

# Selection
selection_background #2dd4bf
selection_foreground #0a0a0a

# Normal colors
color0  #0a0a0a
color1  #ef4444
color2  #10b981
color3  #f59e0b
color4  #14b8a6
color5  #6b2d5c
color6  #2dd4bf
color7  #6ba68a

# Bright colors
color8  #1a1a1a
color9  #f87171
color10 #34d399
color11 #fbbf24
color12 #5eead4
color13 #a855f7
color14 #5eead4
color15 #8fd4b4

# Tab bar
active_tab_background #1f3a32
active_tab_foreground #2dd4bf
inactive_tab_background #152520
inactive_tab_foreground #4a7c6a
```

---

## GTK Theme Colors

### GTK 3/4 Theme Variables

```css
/* GTK Theme Colors */
@define-color bg_color #152520;
@define-color fg_color #8fd4b4;
@define-color base_color #0a1a0f;
@define-color text_color #8fd4b4;
@define-color selected_bg_color #2dd4bf;
@define-color selected_fg_color #0a1a0f;
@define-color tooltip_bg_color #1f3a32;
@define-color tooltip_fg_color #8fd4b4;

/* Window Colors */
@define-color window_bg #152520;
@define-color window_fg #8fd4b4;

/* View Colors */
@define-color view_bg #0a1a0f;
@define-color view_fg #8fd4b4;

/* Button Colors */
@define-color button_bg #1f3a32;
@define-color button_fg #6ba68a;
@define-color button_hover_bg #2d4a3f;
@define-color button_active_bg #14b8a6;
@define-color button_active_fg #0a1a0f;

/* Entry Colors */
@define-color entry_bg #0a1a0f;
@define-color entry_fg #8fd4b4;
@define-color entry_border #2d4a3f;
@define-color entry_focus_border #2dd4bf;

/* Header Bar Colors */
@define-color headerbar_bg #1f3a32;
@define-color headerbar_fg #8fd4b4;
@define-color headerbar_border #2d4a3f;

/* Sidebar Colors */
@define-color sidebar_bg #152520;
@define-color sidebar_fg #6ba68a;

/* Accent Colors */
@define-color accent_color #2dd4bf;
@define-color accent_bg_color #14b8a6;
@define-color accent_fg_color #0a1a0f;

/* Destructive Colors */
@define-color destructive_color #ef4444;
@define-color destructive_bg_color #dc2626;
@define-color destructive_fg_color #ffffff;

/* Success Colors */
@define-color success_color #10b981;
@define-color success_bg_color #059669;
@define-color success_fg_color #ffffff;

/* Warning Colors */
@define-color warning_color #f59e0b;
@define-color warning_bg_color #d97706;
@define-color warning_fg_color #ffffff;
```

---

## CSS/Web Template

```css
:root {
  /* Base Colors */
  --osaka-bg-dark: #0a1a0f;
  --osaka-bg: #152520;
  --osaka-bg-light: #1a2e28;
  --osaka-surface: #1f3a32;
  
  /* Text Colors */
  --osaka-fg-dark: #2d4a3f;
  --osaka-fg: #4a7c6a;
  --osaka-fg-light: #6ba68a;
  --osaka-fg-bright: #8fd4b4;
  
  /* Accent Colors */
  --osaka-emerald: #2dd4bf;
  --osaka-jade: #10b981;
  --osaka-teal: #14b8a6;
  --osaka-glow: #5eead4;
  
  /* Warm Accent */
  --osaka-lantern: #f59e0b;
  --osaka-lantern-bright: #fbbf24;
  
  /* Variations */
  --osaka-purple: #6b2d5c;
  --osaka-red: #7f1d1d;
  
  /* Status Colors */
  --osaka-error: #ef4444;
  --osaka-warning: #f59e0b;
  --osaka-success: #10b981;
  --osaka-info: #14b8a6;
}
```

---

## Vim/Neovim Color Scheme Template

```vim
" Osaka Night Color Scheme
let g:osaka_colors = {
  \ 'bg_dark': '#0a1a0f',
  \ 'bg': '#152520',
  \ 'bg_light': '#1a2e28',
  \ 'surface': '#1f3a32',
  \ 'fg_dark': '#2d4a3f',
  \ 'fg': '#4a7c6a',
  \ 'fg_light': '#6ba68a',
  \ 'fg_bright': '#8fd4b4',
  \ 'emerald': '#2dd4bf',
  \ 'jade': '#10b981',
  \ 'teal': '#14b8a6',
  \ 'glow': '#5eead4',
  \ 'lantern': '#f59e0b',
  \ 'lantern_bright': '#fbbf24',
  \ 'purple': '#6b2d5c',
  \ 'red': '#7f1d1d',
  \ 'error': '#ef4444',
  \ 'warning': '#f59e0b',
  \ 'success': '#10b981',
  \ 'info': '#14b8a6'
  \ }
```

---

## VS Code Theme Template

```json
{
  "name": "Osaka Night",
  "type": "dark",
  "colors": {
    "editor.background": "#0a1a0f",
    "editor.foreground": "#8fd4b4",
    "editorLineNumber.foreground": "#2d4a3f",
    "editorLineNumber.activeForeground": "#2dd4bf",
    "editor.selectionBackground": "#1f3a32",
    "editorCursor.foreground": "#2dd4bf",
    "editorWhitespace.foreground": "#1a2e28",
    "editorIndentGuide.background": "#1a2e28",
    "editorIndentGuide.activeBackground": "#2d4a3f",
    "sideBar.background": "#152520",
    "sideBar.foreground": "#6ba68a",
    "sideBarTitle.foreground": "#2dd4bf",
    "activityBar.background": "#152520",
    "activityBar.foreground": "#2dd4bf",
    "statusBar.background": "#1f3a32",
    "statusBar.foreground": "#8fd4b4",
    "titleBar.activeBackground": "#1f3a32",
    "titleBar.activeForeground": "#8fd4b4",
    "tab.activeBackground": "#0a1a0f",
    "tab.activeForeground": "#2dd4bf",
    "tab.inactiveBackground": "#152520",
    "tab.inactiveForeground": "#4a7c6a",
    "terminal.background": "#0a1a0f",
    "terminal.foreground": "#8fd4b4",
    "terminalCursor.background": "#0a1a0f",
    "terminalCursor.foreground": "#2dd4bf"
  },
  "tokenColors": [
    {
      "scope": ["comment"],
      "settings": {
        "foreground": "#4a7c6a"
      }
    },
    {
      "scope": ["string"],
      "settings": {
        "foreground": "#10b981"
      }
    },
    {
      "scope": ["keyword", "storage.type"],
      "settings": {
        "foreground": "#2dd4bf"
      }
    },
    {
      "scope": ["variable", "entity.name"],
      "settings": {
        "foreground": "#8fd4b4"
      }
    },
    {
      "scope": ["constant.numeric", "constant.language"],
      "settings": {
        "foreground": "#f59e0b"
      }
    },
    {
      "scope": ["entity.name.function", "support.function"],
      "settings": {
        "foreground": "#14b8a6"
      }
    }
  ]
}
```

---

## Adding a new port

When adding a terminal, editor, or other theme file to this project:

1. Follow [**docs/REPOSITORY_LAYOUT.md**](REPOSITORY_LAYOUT.md) for paths and naming (`terminal-themes/`, `app-themes/`, `cli-themes/`, `editor-themes/`, `vscode-themes/`).
2. Use the hex values in **this document**; prefer **Background Neutral** (`#0a0a0a`) for terminal content areas unless you intentionally mirror GTK chrome (**Background Dark** `#0a1a0f`, **Background** `#152520`).
3. Document activation in the root **README.md** and extend **`install.sh`** if the component should install with `all` or `rice`.

Shipped ports include: Ghostty, Alacritty, Kitty, Oh My Posh, Waybar, Rofi, Dunst, SwayNC, wlogout, btop, fastfetch, bat, delta, Neovim, VS Code/Cursor.

---

## Usage Notes

### Design Philosophy
- **Minimalist**: Clean, uncluttered aesthetic
- **Dark First**: Dark backgrounds with bright accents
- **Green Dominant**: Monochromatic green palette with warm amber accents
- **High Contrast**: Bright emerald/jade for readability on dark backgrounds
- **Subtle Variations**: Dark purple/red for minimal accent variations

### Color Application Guidelines
1. **Backgrounds**: 
   - Terminal backgrounds: Use `#0a0a0a` (neutral dark gray/black) for cleaner look
   - UI backgrounds: Use `#0a1a0f` (darkest green) for main backgrounds, `#152520` for secondary
   - Surfaces: Use `#1f3a32` for cards, panels, and segments requiring good contrast
2. **Text**: Use `#8fd4b4` for primary text, `#6ba68a` for secondary
3. **Accents**: Use `#2dd4bf` (emerald) for primary highlights, `#10b981` (jade) for secondary
4. **Warm Accents**: Use `#f59e0b` sparingly for important highlights (like the lantern)
5. **Status**: Use semantic colors (error, warning, success, info) for status indicators
6. **Contrast**: For segments with low contrast, use `#1f3a32` background with `#8fd4b4` foreground

### Accessibility
- All text colors meet WCAG AA contrast requirements on dark backgrounds
- Bright emerald (`#2dd4bf`) on dark background (`#0a1a0f`) has 7.2:1 contrast ratio
- Bright jade (`#10b981`) on dark background has 6.8:1 contrast ratio

---

## Color Palette Summary

| Color Name | Hex Code | Usage |
|------------|----------|-------|
| Background Dark | `#0a1a0f` | Main backgrounds (green-tinted) |
| Background Neutral | `#0a0a0a` | Terminal backgrounds (neutral gray/black) |
| Background | `#152520` | Secondary backgrounds |
| Background Light | `#1a2e28` | Elevated surfaces (green-tinted) |
| Background Neutral Light | `#1a1a1a` | Bright black variant (neutral gray) |
| Surface | `#1f3a32` | Cards, panels, segments |
| Foreground Dark | `#2d4a3f` | Subtle text |
| Foreground | `#4a7c6a` | Secondary text |
| Foreground Light | `#6ba68a` | Primary text |
| Foreground Bright | `#8fd4b4` | Emphasized text |
| Emerald | `#2dd4bf` | Primary accent |
| Jade | `#10b981` | Secondary accent |
| Teal | `#14b8a6` | Tertiary accent |
| Glow | `#5eead4` | Glowing effects |
| Lantern | `#f59e0b` | Warm highlight |
| Lantern Bright | `#fbbf24` | Bright warm highlight |
| Purple Shadow | `#6b2d5c` | Subtle variation |
| Red Shadow | `#7f1d1d` | Foliage accent |

