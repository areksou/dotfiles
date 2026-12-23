-- primary-light.nvim
-- Minimal 8-color light colorscheme

vim.cmd("highlight clear")

if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.o.background = "light"
vim.g.colors_name = "primary-light"

local set = vim.api.nvim_set_hl

-----------------------------------------------------------------------------
-- Palette
-----------------------------------------------------------------------------

local c = {
  bg       = "#f0f0f0", -- main background
  fg       = "#000000", -- main foreground (18.4:1) — identifiers, punctuation, active UI

  platinum = "#dcdcdc", -- bright gray — cursorline, statusline, popups, diff bg
  chrome   = "#c8c8c8", -- subtle gray — whitespace
  silver   = "#b8b8b8", -- muted gray  — line numbers, borders, visual/search bg
  iron     = "#6d6d6d", -- dim gray    — comments, unused/deprecated code

  red      = "#9c2828", -- crimson (6.8:1) — errors, exceptions, escapes, deletions
  green    = "#26633b", -- pine    (6.3:1) — strings, literals, constants, additions
  blue     = "#003893", -- cobalt  (7.6:1) — keywords, types, imports, changes
}

-----------------------------------------------------------------------------
-- Editor
-----------------------------------------------------------------------------

set(0, "Normal",       { fg = c.fg, bg = c.bg })
set(0, "NormalFloat",  { fg = c.fg, bg = c.bg })
set(0, "FloatBorder",  { fg = c.silver, bg = c.bg })

set(0, "Cursor",       { fg = c.bg, bg = c.fg })
set(0, "CursorLine",   { bg = c.platinum })
set(0, "CursorColumn", { bg = c.platinum })

set(0, "LineNr",       { fg = c.silver, bg = c.bg })
set(0, "CursorLineNr", { fg = c.fg, bg = c.platinum, bold = true })
set(0, "FoldColumn",   { fg = c.silver, bg = c.bg })
set(0, "SignColumn",   { fg = c.silver, bg = c.bg })

set(0, "Whitespace",   { fg = c.chrome })
set(0, "NonText",      { fg = c.silver })
set(0, "EndOfBuffer",  { fg = c.platinum })

set(0, "ColorColumn",  { bg = c.platinum })

-----------------------------------------------------------------------------
-- Selections / searching / matching
-----------------------------------------------------------------------------

set(0, "Visual",     { bg = c.platinum, fg = c.iron })
set(0, "VisualNOS",  { bg = c.platinum, fg = c.iron })

set(0, "Search",     { fg = c.fg, bg = c.silver })
set(0, "CurSearch",  { fg = c.bg, bg = c.red, bold = true })
set(0, "IncSearch",  { fg = c.bg, bg = c.red, bold = true })

set(0, "MatchParen", { fg = c.blue, bg = c.silver, bold = true, underline = true })

-----------------------------------------------------------------------------
-- Window separators / status / tabs
-----------------------------------------------------------------------------

set(0, "WinSeparator", { fg = c.silver, bg = c.bg })
set(0, "VertSplit",    { fg = c.silver, bg = c.bg })

set(0, "StatusLine",   { fg = c.fg, bg = c.platinum, bold = true })
set(0, "StatusLineNC", { fg = c.iron, bg = c.platinum })

set(0, "TabLine",      { fg = c.iron, bg = c.platinum })
set(0, "TabLineSel",   { fg = c.fg, bg = c.bg, bold = true })
set(0, "TabLineFill",  { bg = c.platinum })

-----------------------------------------------------------------------------
-- Popup menu
-----------------------------------------------------------------------------

set(0, "Pmenu",      { fg = c.fg, bg = c.platinum })
set(0, "PmenuSel",   { fg = c.bg, bg = c.blue, bold = true })
set(0, "PmenuSbar",  { bg = c.platinum })
set(0, "PmenuThumb", { bg = c.iron })

-----------------------------------------------------------------------------
-- Messages / headings
-----------------------------------------------------------------------------

set(0, "Directory", { fg = c.blue, bold = true })
set(0, "Title",     { fg = c.fg, bold = true })
set(0, "Question",  { fg = c.green, bold = true })
set(0, "MoreMsg",   { fg = c.green, bold = true })

set(0, "Todo",      { fg = c.bg, bg = c.red, bold = true })

-----------------------------------------------------------------------------
-- Diagnostics
-----------------------------------------------------------------------------

set(0, "DiagnosticError",       { fg = c.red, bold = true })
set(0, "DiagnosticWarn",        { fg = c.red, italic = true })
set(0, "DiagnosticInfo",        { fg = c.blue })
set(0, "DiagnosticHint",        { fg = c.iron, italic = true })
set(0, "DiagnosticUnnecessary", { fg = c.iron })
set(0, "DiagnosticDeprecated",  { fg = c.iron, strikethrough = true })

set(0, "DiagnosticUnderlineError", { undercurl = true, sp = c.red })
set(0, "DiagnosticUnderlineWarn",  { undercurl = true, sp = c.red })
set(0, "DiagnosticUnderlineInfo",  { underline = true, sp = c.blue })
set(0, "DiagnosticUnderlineHint",  { underdotted = true, sp = c.iron })

set(0, "DiagnosticVirtualTextError", { fg = c.red, bg = c.platinum, bold = true })
set(0, "DiagnosticVirtualTextWarn",  { fg = c.red, bg = c.platinum, italic = true })
set(0, "DiagnosticVirtualTextInfo",  { fg = c.blue, italic = true })
set(0, "DiagnosticVirtualTextHint",  { fg = c.iron, italic = true })

-----------------------------------------------------------------------------
-- Base syntax
-----------------------------------------------------------------------------

-- Comments (iron + italic)
set(0, "Comment", { fg = c.iron, italic = true })

-- Literals & constants (green)
set(0, "Constant",  { fg = c.green })
set(0, "String",    { fg = c.green })
set(0, "Character", { fg = c.green })
set(0, "Number",    { fg = c.green })
set(0, "Float",     { fg = c.green })
set(0, "Boolean",   { fg = c.green, bold = true })

-- Names (definitions bolded via Tree-sitter/LSP below; calls stay plain)
set(0, "Identifier", { fg = c.fg })
set(0, "Function",   { fg = c.fg })

-- Keywords / control flow (blue; exceptions in red)
set(0, "Statement",   { fg = c.blue })
set(0, "Conditional", { fg = c.blue })
set(0, "Repeat",      { fg = c.blue })
set(0, "Label",       { fg = c.blue })
set(0, "Keyword",     { fg = c.blue })
set(0, "Exception",   { fg = c.red })

set(0, "Operator", { fg = c.fg })

-- Types (blue)
set(0, "Type",         { fg = c.blue })
set(0, "StorageClass", { fg = c.blue })
set(0, "Structure",    { fg = c.blue })
set(0, "Typedef",      { fg = c.blue })

-- Preprocessor (blue)
set(0, "PreProc", { fg = c.blue })
set(0, "Include", { fg = c.blue })
set(0, "Define",  { fg = c.blue })
set(0, "Macro",   { fg = c.blue })

-- Misc syntax
set(0, "Special",     { fg = c.red })
set(0, "SpecialChar", { fg = c.red, bold = true }) -- escape sequences stand out inside strings
set(0, "Delimiter",   { fg = c.fg })

-----------------------------------------------------------------------------
-- Diffs / version control
-----------------------------------------------------------------------------

set(0, "DiffAdd",    { fg = c.green, bg = c.platinum, bold = true })
set(0, "DiffChange", { fg = c.blue, bg = c.platinum })
set(0, "DiffDelete", { fg = c.red, bg = c.bg, strikethrough = true })
set(0, "DiffText",   { fg = c.bg, bg = c.blue, bold = true })

set(0, "GitSignsAdd",    { fg = c.green, bold = true })
set(0, "GitSignsChange", { fg = c.blue, bold = true })
set(0, "GitSignsDelete", { fg = c.red, bold = true })

-----------------------------------------------------------------------------
-- Tree-sitter
-----------------------------------------------------------------------------

-- Comments
set(0, "@comment",               { fg = c.iron, italic = true })
set(0, "@comment.documentation", { fg = c.iron, italic = true })

-- Variables
set(0, "@variable",                   { fg = c.fg })
set(0, "@variable.builtin",           { fg = c.blue, italic = true })
set(0, "@variable.parameter",         { fg = c.fg })
set(0, "@variable.parameter.builtin", { fg = c.blue, italic = true })
set(0, "@variable.member",            { fg = c.fg })

-- Functions (definitions bold, calls plain)
set(0, "@function",             { fg = c.fg, bold = true })
set(0, "@function.method",      { fg = c.fg, bold = true })
set(0, "@function.call",        { fg = c.fg })
set(0, "@function.method.call", { fg = c.fg })
set(0, "@function.builtin",     { fg = c.blue })

set(0, "@constructor", { fg = c.blue })

-- Keywords
set(0, "@keyword",             { fg = c.blue })
set(0, "@keyword.function",    { fg = c.blue })
set(0, "@keyword.conditional", { fg = c.blue })
set(0, "@keyword.repeat",      { fg = c.blue })
set(0, "@keyword.exception",   { fg = c.red })
set(0, "@keyword.return",      { fg = c.blue })

-- Types
set(0, "@type",            { fg = c.blue })
set(0, "@type.definition", { fg = c.blue, bold = true })
set(0, "@type.builtin",    { fg = c.blue })

-- Constants / literals
set(0, "@constant",         { fg = c.green })
set(0, "@constant.builtin", { fg = c.green, bold = true })

set(0, "@string",    { fg = c.green })
set(0, "@character", { fg = c.green })
set(0, "@number",    { fg = c.green })
set(0, "@boolean",   { fg = c.green, bold = true })

-- Operators / punctuation
set(0, "@operator",              { fg = c.fg })
set(0, "@punctuation.delimiter", { fg = c.fg })
set(0, "@punctuation.bracket",   { fg = c.fg })
set(0, "@punctuation.special",   { fg = c.red }) -- string interpolation delimiters stand out inside green strings

-- Markup
set(0, "@markup.heading", { fg = c.fg, bold = true })
set(0, "@markup.strong",  { fg = c.fg, bold = true })
set(0, "@markup.italic",  { fg = c.fg, italic = true })
set(0, "@markup.link",    { fg = c.blue, underline = true })

-----------------------------------------------------------------------------
-- LSP semantic tokens
-----------------------------------------------------------------------------

-- Leave empty so LSP does not override Tree-sitter comment/Todo highlights
set(0, "@lsp.type.comment", {})

-- Keep usages plain; let declaration/definition modifiers apply bold
set(0, "@lsp.type.function",  { fg = c.fg })
set(0, "@lsp.type.method",    { fg = c.fg })
set(0, "@lsp.type.parameter", { fg = c.fg })
set(0, "@lsp.type.property",  { fg = c.fg })
set(0, "@lsp.type.variable",  { fg = c.fg })

set(0, "@lsp.type.class",     { fg = c.blue })
set(0, "@lsp.type.struct",    { fg = c.blue })
set(0, "@lsp.type.enum",      { fg = c.blue })
set(0, "@lsp.type.interface", { fg = c.blue })

-- Highlight where symbols are defined/declared or deprecated
set(0, "@lsp.mod.definition",  { fg = c.fg, bold = true })
set(0, "@lsp.mod.declaration", { fg = c.fg, bold = true })
set(0, "@lsp.mod.deprecated",  { fg = c.iron, strikethrough = true })
