vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "omar"

local c = {
  bg = "#14161b",
  bg_alt = "#1c1f26",
  bg_hl = "#262a33",
  fg = "#c9d1d9",
  dim = "#5c6370",
  red = "#e06c75",
  green = "#98c379",
  yellow = "#e5c07b",
  blue = "#61afef",
  purple = "#c678dd",
  cyan = "#56b6c2",
  orange = "#d19a66",
}

local function hl(group, opts) vim.api.nvim_set_hl(0, group, opts) end

-- UI
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.bg_alt })
hl("FloatBorder", { fg = c.dim, bg = c.bg_alt })
hl("CursorLine", { bg = c.bg_alt })
hl("Visual", { bg = c.bg_hl })
hl("LineNr", { fg = c.dim })
hl("CursorLineNr", { fg = c.yellow, bold = true })
hl("SignColumn", { bg = c.bg })
hl("WinSeparator", { fg = c.bg_hl })
hl("StatusLine", { fg = c.fg, bg = c.bg_hl })
hl("StatusLineNC", { fg = c.dim, bg = c.bg_alt })
hl("Pmenu", { fg = c.fg, bg = c.bg_alt })
hl("PmenuSel", { fg = c.bg, bg = c.blue })
hl("Search", { fg = c.bg, bg = c.yellow })
hl("IncSearch", { fg = c.bg, bg = c.orange })
hl("MatchParen", { fg = c.orange, bold = true })
hl("Directory", { fg = c.blue })

-- Syntax (Treesitter @groups fall back to these)
hl("Comment", { fg = c.dim, italic = true })
hl("Constant", { fg = c.orange })
hl("String", { fg = c.green })
hl("Number", { fg = c.orange })
hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.blue })
hl("Statement", { fg = c.purple })
hl("Keyword", { fg = c.purple })
hl("Operator", { fg = c.cyan })
hl("PreProc", { fg = c.cyan })
hl("Type", { fg = c.yellow })
hl("Special", { fg = c.cyan })
hl("Error", { fg = c.red })

-- Diagnostics (COC uses these)
hl("DiagnosticError", { fg = c.red })
hl("DiagnosticWarn", { fg = c.yellow })
hl("DiagnosticInfo", { fg = c.blue })
hl("DiagnosticHint", { fg = c.cyan })
hl("CocErrorSign", { fg = c.red })
hl("CocWarningSign", { fg = c.yellow })
hl("CocInfoSign", { fg = c.blue })
hl("CocHintSign", { fg = c.cyan })
hl("CocMenuSel", { bg = c.bg_hl })

-- Git signs / diff
hl("DiffAdd", { bg = "#1f2d1f" })
hl("DiffChange", { bg = "#2a2a1c" })
hl("DiffDelete", { bg = "#2d1f1f" })

-- Netrw
hl("netrwDir", { fg = c.blue, bold = true })
hl("netrwClassify", { fg = c.dim }) -- trailing / * @ markers
hl("netrwExe", { fg = c.green })
hl("netrwSymLink", { fg = c.cyan, italic = true })
hl("netrwTreeBar", { fg = c.bg_hl }) -- the tree guide lines
hl("netrwPlain", { fg = c.fg })
hl("netrwLink", { fg = c.cyan })
hl("netrwComment", { fg = c.dim, italic = true })
hl("netrwMarkFile", { fg = c.bg, bg = c.yellow }) -- files you've marked with mf
hl("netrwHelpCmd", { fg = c.purple })
hl("netrwVersion", { fg = c.dim })
hl("netrwList", { fg = c.fg })
hl("netrwCompress", { fg = c.orange })
hl("netrwData", { fg = c.orange })
hl("netrwDoc", { fg = c.orange })
hl("netrwLib", { fg = c.purple })
hl("netrwMakefile", { fg = c.yellow })
hl("netrwTags", { fg = c.dim })
