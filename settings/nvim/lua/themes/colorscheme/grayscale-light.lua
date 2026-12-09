-- grayscalescale-light.nvim
-- Minimal grayscale colorscheme optimized for readability

vim.cmd("highlight clear")

if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.o.background = "light"
vim.g.colors_name = "grayscale-light"

local set = vim.api.nvim_set_hl

-----------------------------------------------------------------------------
-- Palette (6 shades total)
-----------------------------------------------------------------------------

local c = {
  bg         = "#f0f0f0", -- main background
  fg         = "#000000", -- main foreground (18.4:1) — identifiers, definitions, active UI

  grayscale1 = "#3d3d3d", -- secondary text  (9.6:1)  — keywords, literals, types
  grayscale2 = "#6d6d6d", -- tertiary text   (4.5:1)  — comments, operators, punctuation (WCAG AA)
  grayscale3 = "#9e9e9e", -- muted chrome    (2.3:1)  — line numbers, whitespace, borders, unused
  grayscale4 = "#d6d6d6", -- surface fill    (1.3:1)  — cursorline, statusline, popups, diff bg
}

-----------------------------------------------------------------------------
-- Editor
-----------------------------------------------------------------------------

set(0, "Normal",       { fg = c.fg, bg = c.bg })
set(0, "NormalFloat",  { fg = c.fg, bg = c.bg })
set(0, "FloatBorder",  { fg = c.grayscale3, bg = c.bg })

set(0, "Cursor",       { fg = c.bg, bg = c.fg })
set(0, "CursorLine",   { bg = c.grayscale4 })
set(0, "CursorColumn", { bg = c.grayscale4 })

set(0, "LineNr",       { fg = c.grayscale3, bg = c.bg })
set(0, "CursorLineNr", { fg = c.fg, bg = c.grayscale4, bold = true })
set(0, "FoldColumn",   { fg = c.grayscale3, bg = c.bg })
set(0, "SignColumn",   { fg = c.grayscale3, bg = c.bg })

set(0, "Whitespace",   { fg = c.grayscale3 })
set(0, "NonText",      { fg = c.grayscale3 })
set(0, "EndOfBuffer",  { fg = c.grayscale4 })

set(0, "ColorColumn",  { bg = c.grayscale4 })

-----------------------------------------------------------------------------
-- Selections / searching / matching
-----------------------------------------------------------------------------

set(0, "Visual",     { fg = c.fg, bg = c.grayscale3 })
set(0, "VisualNOS",  { fg = c.fg, bg = c.grayscale3 })

set(0, "Search",     { fg = c.fg, bg = c.grayscale4, underline = true })
set(0, "CurSearch",  { fg = c.bg, bg = c.fg, bold = true })
set(0, "IncSearch",  { fg = c.bg, bg = c.fg, bold = true })

set(0, "MatchParen", { fg = c.fg, bg = c.grayscale4, bold = true, underline = true })

-----------------------------------------------------------------------------
-- Window separators / status / tabs
-----------------------------------------------------------------------------

set(0, "WinSeparator", { fg = c.grayscale3, bg = c.bg })
set(0, "VertSplit",    { fg = c.grayscale3, bg = c.bg })

set(0, "StatusLine",   { fg = c.fg, bg = c.grayscale4, bold = true })
set(0, "StatusLineNC", { fg = c.grayscale2, bg = c.grayscale4 })

set(0, "TabLine",      { fg = c.grayscale2, bg = c.grayscale4 })
set(0, "TabLineSel",   { fg = c.fg, bg = c.bg, bold = true })
set(0, "TabLineFill",  { bg = c.grayscale4 })

-----------------------------------------------------------------------------
-- Popup menu
-----------------------------------------------------------------------------

set(0, "Pmenu",      { fg = c.fg, bg = c.grayscale4 })
set(0, "PmenuSel",   { fg = c.bg, bg = c.fg, bold = true })
set(0, "PmenuSbar",  { bg = c.grayscale4 })
set(0, "PmenuThumb", { bg = c.grayscale2 })

-----------------------------------------------------------------------------
-- Messages / headings
-----------------------------------------------------------------------------

set(0, "Directory", { fg = c.fg, bold = true })
set(0, "Title",     { fg = c.fg, bold = true })
set(0, "Question",  { fg = c.fg, bold = true })
set(0, "MoreMsg",   { fg = c.grayscale1, bold = true })

set(0, "Todo",      { fg = c.bg, bg = c.grayscale1, bold = true })

-----------------------------------------------------------------------------
-- Diagnostics
-----------------------------------------------------------------------------

set(0, "DiagnosticError",       { fg = c.fg, bold = true })
set(0, "DiagnosticWarn",        { fg = c.grayscale1, bold = true })
set(0, "DiagnosticInfo",        { fg = c.grayscale2 })
set(0, "DiagnosticHint",        { fg = c.grayscale2, italic = true })
set(0, "DiagnosticUnnecessary", { fg = c.grayscale3 })
set(0, "DiagnosticDeprecated",  { fg = c.grayscale2, strikethrough = true })

set(0, "DiagnosticUnderlineError", { undercurl = true, sp = c.fg })
set(0, "DiagnosticUnderlineWarn",  { undercurl = true, sp = c.grayscale1 })
set(0, "DiagnosticUnderlineInfo",  { underline = true, sp = c.grayscale2 })
set(0, "DiagnosticUnderlineHint",  { underdotted = true, sp = c.grayscale3 })

set(0, "DiagnosticVirtualTextError", { fg = c.fg, bg = c.grayscale4, bold = true })
set(0, "DiagnosticVirtualTextWarn",  { fg = c.grayscale1, bg = c.grayscale4, italic = true })
set(0, "DiagnosticVirtualTextInfo",  { fg = c.grayscale2, italic = true })
set(0, "DiagnosticVirtualTextHint",  { fg = c.grayscale3, italic = true })

-----------------------------------------------------------------------------
-- Base syntax
-----------------------------------------------------------------------------

-- Comments (dim + italic)
set(0, "Comment", { fg = c.grayscale2, italic = true })

-- Literals (non-italic so they stay distinct from comments)
set(0, "Constant",  { fg = c.grayscale1 })
set(0, "String",    { fg = c.grayscale1 })
set(0, "Character", { fg = c.grayscale1 })
set(0, "Number",    { fg = c.grayscale1 })
set(0, "Float",     { fg = c.grayscale1 })
set(0, "Boolean",   { fg = c.grayscale1 })

-- Names (definitions bolded via Tree-sitter/LSP below; calls stay plain)
set(0, "Identifier", { fg = c.fg })
set(0, "Function",   { fg = c.fg })

-- Keywords / control flow (calm, un-bolded)
set(0, "Statement",   { fg = c.grayscale1 })
set(0, "Conditional", { fg = c.grayscale1 })
set(0, "Repeat",      { fg = c.grayscale1 })
set(0, "Label",       { fg = c.grayscale1 })
set(0, "Keyword",     { fg = c.grayscale1 })
set(0, "Exception",   { fg = c.grayscale1 })

set(0, "Operator", { fg = c.grayscale2 })

-- Types
set(0, "Type",         { fg = c.grayscale1 })
set(0, "StorageClass", { fg = c.grayscale1 })
set(0, "Structure",    { fg = c.grayscale1 })
set(0, "Typedef",      { fg = c.grayscale1 })

-- Preprocessor
set(0, "PreProc", { fg = c.grayscale1 })
set(0, "Include", { fg = c.grayscale1 })
set(0, "Define",  { fg = c.grayscale1 })
set(0, "Macro",   { fg = c.grayscale1 })

-- Misc syntax
set(0, "Special",     { fg = c.fg })
set(0, "SpecialChar", { fg = c.fg, bold = true }) -- escape sequences stand out inside strings
set(0, "Delimiter",   { fg = c.grayscale2 })

-----------------------------------------------------------------------------
-- Diffs / version control
-----------------------------------------------------------------------------

set(0, "DiffAdd",    { bg = c.grayscale4 })
set(0, "DiffChange", { bg = c.grayscale4 })
set(0, "DiffDelete", { fg = c.grayscale3, bg = c.bg, strikethrough = true })
set(0, "DiffText",   { fg = c.fg, bg = c.grayscale3, bold = true })

set(0, "GitSignsAdd",    { fg = c.fg, bold = true })
set(0, "GitSignsChange", { fg = c.grayscale2 })
set(0, "GitSignsDelete", { fg = c.grayscale1 })

-----------------------------------------------------------------------------
-- Tree-sitter
-----------------------------------------------------------------------------

-- Comments
set(0, "@comment",               { fg = c.grayscale2, italic = true })
set(0, "@comment.documentation", { fg = c.grayscale1, italic = true })

-- Variables
set(0, "@variable",                   { fg = c.fg })
set(0, "@variable.builtin",           { fg = c.grayscale1, italic = true })
set(0, "@variable.parameter",         { fg = c.fg })
set(0, "@variable.parameter.builtin", { fg = c.grayscale1, italic = true })
set(0, "@variable.member",            { fg = c.fg })

-- Functions (definitions bold, calls plain)
set(0, "@function",             { fg = c.fg, bold = true })
set(0, "@function.method",      { fg = c.fg, bold = true })
set(0, "@function.call",        { fg = c.fg })
set(0, "@function.method.call", { fg = c.fg })
set(0, "@function.builtin",     { fg = c.grayscale1 })

set(0, "@constructor", { fg = c.fg })

-- Keywords (calm, un-bolded)
set(0, "@keyword",             { fg = c.grayscale1 })
set(0, "@keyword.function",    { fg = c.grayscale1 })
set(0, "@keyword.conditional", { fg = c.grayscale1 })
set(0, "@keyword.repeat",      { fg = c.grayscale1 })
set(0, "@keyword.exception",   { fg = c.grayscale1 })
set(0, "@keyword.return",      { fg = c.grayscale1 })

-- Types
set(0, "@type",            { fg = c.grayscale1 })
set(0, "@type.definition", { fg = c.fg, bold = true })
set(0, "@type.builtin",    { fg = c.grayscale1 })

-- Constants / literals
set(0, "@constant",         { fg = c.grayscale1 })
set(0, "@constant.builtin", { fg = c.grayscale1 })

set(0, "@string",    { fg = c.grayscale1 })
set(0, "@character", { fg = c.grayscale1 })
set(0, "@number",    { fg = c.grayscale1 })
set(0, "@boolean",   { fg = c.grayscale1 })

-- Operators / punctuation
set(0, "@operator",              { fg = c.grayscale2 })
set(0, "@punctuation.delimiter", { fg = c.grayscale2 })
set(0, "@punctuation.bracket",   { fg = c.grayscale2 })
set(0, "@punctuation.special",   { fg = c.fg }) -- string interpolation delimiters stay crisp

-- Markup
set(0, "@markup.heading", { fg = c.fg, bold = true })
set(0, "@markup.strong",  { fg = c.fg, bold = true })
set(0, "@markup.italic",  { fg = c.fg, italic = true })
set(0, "@markup.link",    { fg = c.grayscale1, underline = true })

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

set(0, "@lsp.type.class",     { fg = c.grayscale1 })
set(0, "@lsp.type.struct",    { fg = c.grayscale1 })
set(0, "@lsp.type.enum",      { fg = c.grayscale1 })
set(0, "@lsp.type.interface", { fg = c.grayscale1 })

-- Highlight where symbols are defined/declared or deprecated
set(0, "@lsp.mod.definition",  { fg = c.fg, bold = true })
set(0, "@lsp.mod.declaration", { fg = c.fg, bold = true })
set(0, "@lsp.mod.deprecated",  { fg = c.grayscale2, strikethrough = true })
