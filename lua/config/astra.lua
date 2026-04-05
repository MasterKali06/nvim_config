-- astra_blue.lua
-- Deep blue, low-fatigue coding colorscheme

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "astra_blue"

local c = {
  -- Core background & text
  bg       = "#012A4A",  -- deep PowerShell-adjacent blue
  bg_soft  = "#05345C",
  bg_dim   = "#083E6B",
  fg       = "#DDE3EE",  -- soft warm white
  fg_dim   = "#AAB6C8",

  -- UI
  cursor   = "#EEF2F8",
  line     = "#04335A",
  visual   = "#0B4A7D",
  border   = "#1C5A8A",
  gutter   = "#2A5F8F",

  -- Semantic colors
  comment  = "#7FA6C6",  -- readable blue-gray
  string   = "#D6B37A",  -- zen amber
  number   = "#9BC59D",  -- soft green
  constant = "#D19A66",
  keyword  = "#9AAEFF",  -- muted indigo
  func     = "#6FC2C2",  -- calm cyan-teal
  type     = "#7FB0D6",  -- steel blue
  variable = "#DDE3EE",
  operator = "#E0AFC2",  -- muted rose
  accent   = "#82B4FF",

  -- Diagnostics
  error    = "#E07A7A",
  warn     = "#E5C07B",
  info     = "#6FC2E8",
  hint     = "#7AA2F7",

  none     = "NONE",
}

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- ======================
-- Editor UI
-- ======================
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalNC", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.bg_soft })
hl("FloatBorder", { fg = c.border, bg = c.bg_soft })

hl("Cursor", { fg = c.bg, bg = c.cursor })
hl("CursorLine", { bg = c.line })
hl("CursorColumn", { bg = c.line })
hl("ColorColumn", { bg = c.line })

hl("Visual", { bg = c.visual })
hl("VisualNOS", { bg = c.visual })

hl("LineNr", { fg = c.gutter })
hl("CursorLineNr", { fg = c.accent, bold = true })

hl("VertSplit", { fg = c.border, bg = c.bg })
hl("WinSeparator", { fg = c.border, bg = c.bg })

hl("StatusLine", { fg = c.fg, bg = c.bg_soft })
hl("StatusLineNC", { fg = c.fg_dim, bg = c.bg_soft })

hl("Pmenu", { fg = c.fg, bg = c.bg_soft })
hl("PmenuSel", { fg = c.bg, bg = c.accent, bold = true })
hl("PmenuSbar", { bg = c.bg_dim })
hl("PmenuThumb", { bg = c.border })

hl("Search", { fg = c.bg, bg = c.string })
hl("IncSearch", { fg = c.bg, bg = c.info, bold = true })

hl("MatchParen", { fg = c.accent, bold = true })

hl("Whitespace", { fg = "#0C355A" })
hl("NonText", { fg = "#0C355A" })
hl("EndOfBuffer", { fg = "#0C355A" })

-- ======================
-- Syntax
-- ======================
hl("Comment", { fg = c.comment, italic = true })

hl("String", { fg = c.string })
hl("Character", { fg = c.string })

hl("Number", { fg = c.number })
hl("Boolean", { fg = c.constant })
hl("Float", { fg = c.number })

hl("Identifier", { fg = c.variable })
hl("Function", { fg = c.func, bold = true })

hl("Statement", { fg = c.keyword })
hl("Conditional", { fg = c.keyword })
hl("Repeat", { fg = c.keyword })
hl("Keyword", { fg = c.keyword, bold = true })
hl("Exception", { fg = c.keyword })

hl("Type", { fg = c.type })
hl("Structure", { fg = c.type })
hl("Typedef", { fg = c.type })

hl("Constant", { fg = c.constant })
hl("PreProc", { fg = c.constant })
hl("Include", { fg = c.constant })
hl("Define", { fg = c.constant })
hl("Macro", { fg = c.constant })

hl("Operator", { fg = c.operator })
hl("Delimiter", { fg = c.fg_dim })
hl("Special", { fg = c.accent })

hl("Todo", { fg = c.bg, bg = c.string, bold = true })

-- ======================
-- Diagnostics
-- ======================
hl("DiagnosticError", { fg = c.error })
hl("DiagnosticWarn", { fg = c.warn })
hl("DiagnosticInfo", { fg = c.info })
hl("DiagnosticHint", { fg = c.hint })

hl("DiagnosticUnderlineError", { undercurl = true, sp = c.error })
hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.warn })
hl("DiagnosticUnderlineInfo", { undercurl = true, sp = c.info })
hl("DiagnosticUnderlineHint", { undercurl = true, sp = c.hint })

-- ======================
-- Git / Diff
-- ======================
hl("DiffAdd", { fg = c.number })
hl("DiffChange", { fg = c.warn })
hl("DiffDelete", { fg = c.error })
hl("DiffText", { fg = c.accent })

-- ======================
-- LSP references
-- ======================
hl("LspReferenceRead", { bg = c.bg_soft })
hl("LspReferenceText", { bg = c.bg_soft })
hl("LspReferenceWrite", { bg = c.bg_soft })

vim.opt.cursorline = true
