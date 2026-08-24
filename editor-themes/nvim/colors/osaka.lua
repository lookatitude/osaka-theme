-- Osaka Night — Neovim colorscheme
-- Install: ./install.sh -c nvim  OR copy to ~/.config/nvim/colors/osaka.lua
-- Use: colorscheme osaka

vim.cmd("hi clear")
vim.g.colors_name = "osaka"

local p = {
  bg_dark = "#0a1a0f",
  bg = "#152520",
  bg_light = "#1a2e28",
  surface = "#1f3a32",
  fg_dark = "#2d4a3f",
  fg_muted = "#4a7c6a",
  fg = "#6ba68a",
  fg_bright = "#8fd4b4",
  emerald = "#2dd4bf",
  jade = "#10b981",
  teal = "#14b8a6",
  glow = "#5eead4",
  lantern = "#f59e0b",
  lantern_bright = "#fbbf24",
  purple = "#6b2d5c",
  red_dark = "#7f1d1d",
  error = "#ef4444",
  warn = "#f59e0b",
  neutral = "#0a0a0a",
}

local function hl(name, opts)
  vim.api.nvim_set_hl(0, name, opts)
end

-- Core UI
hl("Normal", { fg = p.fg_bright, bg = p.bg_dark })
hl("NormalNC", { fg = p.fg, bg = p.bg_dark })
hl("Cursor", { fg = p.neutral, bg = p.emerald })
hl("CursorLine", { bg = p.bg })
hl("CursorColumn", { bg = p.bg })
hl("LineNr", { fg = p.fg_dark })
hl("CursorLineNr", { fg = p.emerald, bold = true })
hl("SignColumn", { bg = p.bg_dark })
hl("Folded", { fg = p.fg_muted, bg = p.surface })
hl("FoldColumn", { fg = p.fg_muted })
hl("Whitespace", { fg = p.bg_light })
hl("NonText", { fg = p.fg_dark })
hl("SpecialKey", { fg = p.teal })

hl("StatusLine", { fg = p.fg_bright, bg = p.surface })
hl("StatusLineNC", { fg = p.fg_muted, bg = p.bg })
hl("WinSeparator", { fg = p.fg_dark })
hl("VertSplit", { fg = p.fg_dark })

hl("Pmenu", { fg = p.fg_bright, bg = p.surface })
hl("PmenuSel", { fg = p.bg_dark, bg = p.emerald })
hl("PmenuThumb", { bg = p.teal })

hl("Visual", { bg = p.surface })
hl("Search", { fg = p.bg_dark, bg = p.lantern_bright })
hl("IncSearch", { fg = p.bg_dark, bg = p.emerald })
hl("CurSearch", { link = "IncSearch" })

hl("DiffAdd", { bg = "#0f2a1f" })
hl("DiffChange", { bg = "#1a2830" })
hl("DiffDelete", { fg = p.error, bg = "#2a1010" })
hl("DiffText", { bg = p.surface })

hl("Comment", { fg = p.fg_muted, italic = true })
hl("Constant", { fg = p.jade })
hl("String", { fg = p.jade })
hl("Character", { fg = p.glow })
hl("Number", { fg = p.lantern })
hl("Boolean", { fg = p.teal })
hl("Float", { fg = p.lantern_bright })

hl("Identifier", { fg = p.fg_bright })
hl("Function", { fg = p.teal })
hl("Statement", { fg = p.emerald })
hl("Conditional", { fg = p.emerald })
hl("Repeat", { fg = p.emerald })
hl("Label", { fg = p.glow })
hl("Operator", { fg = p.teal })
hl("Keyword", { fg = p.emerald })
hl("Exception", { fg = p.warn })

hl("PreProc", { fg = p.purple })
hl("Include", { fg = p.purple })
hl("Define", { fg = p.purple })
hl("Macro", { fg = p.glow })
hl("PreCondit", { fg = p.teal })

hl("Type", { fg = p.teal })
hl("StorageClass", { fg = p.emerald })
hl("Structure", { fg = p.teal })
hl("Typedef", { fg = p.emerald })

hl("Special", { fg = p.glow })
hl("SpecialChar", { fg = p.lantern })
hl("Tag", { fg = p.jade })
hl("Delimiter", { fg = p.fg })
hl("SpecialComment", { fg = p.fg_muted })
hl("Debug", { fg = p.warn })

hl("Underlined", { underline = true })
hl("Ignore", { fg = p.bg_dark })
hl("Error", { fg = p.error })
hl("Todo", { fg = p.lantern_bright, bold = true })

hl("MatchParen", { fg = p.bg_dark, bg = p.emerald, bold = true })

-- Diagnostics
hl("DiagnosticError", { fg = p.error })
hl("DiagnosticWarn", { fg = p.warn })
hl("DiagnosticInfo", { fg = p.teal })
hl("DiagnosticHint", { fg = p.fg_muted })

-- Treesitter (Neovim 0.9+)
hl("@comment", { link = "Comment" })
hl("@keyword", { link = "Keyword" })
hl("@keyword.function", { fg = p.emerald })
hl("@keyword.return", { fg = p.emerald })
hl("@function", { fg = p.teal })
hl("@function.call", { fg = p.teal })
hl("@method", { fg = p.teal })
hl("@constructor", { fg = p.glow })
hl("@parameter", { fg = p.fg_bright })
hl("@variable", { fg = p.fg_bright })
hl("@variable.member", { fg = p.fg })
hl("@property", { fg = p.glow })
hl("@field", { fg = p.glow })
hl("@constant", { fg = p.jade })
hl("@constant.builtin", { fg = p.teal })
hl("@string", { link = "String" })
hl("@number", { link = "Number" })
hl("@boolean", { link = "Boolean" })
hl("@type", { fg = p.teal })
hl("@type.builtin", { fg = p.emerald })
hl("@namespace", { fg = p.fg })
hl("@module", { fg = p.fg })
hl("@punctuation.bracket", { fg = p.fg_muted })
hl("@punctuation.delimiter", { fg = p.fg_muted })
hl("@operator", { fg = p.teal })
hl("@tag", { fg = p.emerald })
hl("@tag.attribute", { fg = p.glow })
hl("@tag.delimiter", { fg = p.fg_muted })

-- Optional UI plugins (groups apply when plugins load; harmless if absent)
hl("TelescopeNormal", { fg = p.fg_bright, bg = p.bg_dark })
hl("TelescopeBorder", { fg = p.fg_dark, bg = p.bg_dark })
hl("TelescopePromptBorder", { fg = p.emerald, bg = p.surface })
hl("TelescopeSelection", { fg = p.bg_dark, bg = p.emerald })
hl("TelescopeMatching", { fg = p.emerald, bold = true })
hl("CmpItemAbbrMatch", { fg = p.emerald, bold = true })
hl("CmpItemKind", { fg = p.teal })
hl("CmpItemKindSnippet", { fg = p.glow })

-- Terminal (guicolors)
local term = {
  p.neutral,
  p.error,
  p.jade,
  p.lantern,
  p.teal,
  p.purple,
  p.emerald,
  p.fg,
  "#1a1a1a",
  "#f87171",
  "#34d399",
  p.lantern_bright,
  p.glow,
  "#a855f7",
  p.glow,
  p.fg_bright,
}
for i, c in ipairs(term) do
  vim.g["terminal_color_" .. (i - 1)] = c
end
