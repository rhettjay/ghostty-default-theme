local M = {}

local palette = require("ghostty_default.palette")

local defaults = {
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    functions = {},
    keywords = {},
    variables = {},
  },
}

M.options = vim.deepcopy(defaults)

local function get_options(opts)
  return vim.tbl_deep_extend("force", vim.deepcopy(defaults), M.options or {}, opts or {})
end

local function set(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

local function styled(spec, style)
  return vim.tbl_extend("force", spec, style or {})
end

local function set_terminal_colors(colors)
  for index, color in ipairs(colors.ansi) do
    vim.g["terminal_color_" .. (index - 1)] = color
  end
end

function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", vim.deepcopy(defaults), opts or {})
end

function M.palette()
  return palette
end

function M.load(opts)
  local config = get_options(opts)
  local c = palette

  vim.cmd("highlight clear")

  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "ghostty-default"

  local bg = config.transparent and c.none or c.bg
  local bg_float = c.bg_dark
  local bg_sidebar = config.transparent and c.none or c.bg_dark
  local bg_cursor = c.bg_alt

  set("Normal", { fg = c.fg, bg = bg })
  set("NormalNC", { fg = c.fg_dim, bg = bg })
  set("NormalFloat", { fg = c.fg, bg = bg_float })
  set("FloatBorder", { fg = c.bright_black, bg = bg_float })
  set("FloatTitle", { fg = c.bright_blue, bg = bg_float, bold = true })
  set("EndOfBuffer", { fg = c.bg, bg = bg })
  set("SignColumn", { fg = c.fg_muted, bg = bg })
  set("FoldColumn", { fg = c.fg_muted, bg = bg })
  set("ColorColumn", { bg = bg_sidebar })
  set("Conceal", { fg = c.blue, bg = bg })
  set("Cursor", { fg = c.cursor_text, bg = c.cursor })
  set("lCursor", { fg = c.cursor_text, bg = c.cursor })
  set("CursorIM", { fg = c.cursor_text, bg = c.cursor })
  set("CursorColumn", { bg = bg_cursor })
  set("CursorLine", { bg = bg_cursor })
  set("CursorLineNr", { fg = c.yellow, bg = bg_cursor, bold = true })
  set("LineNr", { fg = c.fg_muted, bg = bg })
  set("Visual", { fg = c.selected_text, bg = c.selection })
  set("VisualNOS", { fg = c.selected_text, bg = c.selection })
  set("Search", { fg = c.bg, bg = c.match })
  set("IncSearch", { fg = c.bg, bg = c.yellow })
  set("CurSearch", { fg = c.bg, bg = c.bright_yellow })
  set("Substitute", { fg = c.bg, bg = c.red })
  set("MatchParen", { fg = c.bright_yellow, bg = c.bg_alt, bold = true })
  set("Pmenu", { fg = c.fg, bg = bg_float })
  set("PmenuSel", { fg = c.bg, bg = c.blue })
  set("PmenuSbar", { bg = c.bg_alt })
  set("PmenuThumb", { bg = c.bright_black })
  set("StatusLine", { fg = c.fg, bg = c.bg_alt })
  set("StatusLineNC", { fg = c.fg_muted, bg = bg_sidebar })
  set("WinSeparator", { fg = c.bg_alt, bg = bg })
  set("VertSplit", { link = "WinSeparator" })
  set("TabLine", { fg = c.fg_dim, bg = bg_sidebar })
  set("TabLineFill", { fg = c.fg_muted, bg = bg_sidebar })
  set("TabLineSel", { fg = c.fg, bg = bg, bold = true })
  set("ToolbarLine", { fg = c.fg, bg = bg_sidebar })
  set("ToolbarButton", { fg = c.bg, bg = c.blue })
  set("WildMenu", { fg = c.bg, bg = c.blue })
  set("ModeMsg", { fg = c.green, bold = true })
  set("MoreMsg", { fg = c.green })
  set("Question", { fg = c.yellow })
  set("WarningMsg", { fg = c.yellow })
  set("ErrorMsg", { fg = c.red })
  set("Title", { fg = c.bright_blue, bold = true })
  set("Directory", { fg = c.blue })
  set("NonText", { fg = c.fg_muted })
  set("SpecialKey", { fg = c.fg_muted })
  set("Whitespace", { fg = c.fg_muted })
  set("Folded", { fg = c.fg_dim, bg = bg_sidebar })
  set("QuickFixLine", { fg = c.bg, bg = c.yellow })

  set("Comment", styled({ fg = c.fg_muted }, config.styles.comments))
  set("Constant", { fg = c.yellow })
  set("String", { fg = c.green })
  set("Character", { fg = c.green })
  set("Number", { fg = c.yellow })
  set("Boolean", { fg = c.yellow })
  set("Float", { fg = c.yellow })
  set("Identifier", styled({ fg = c.fg }, config.styles.variables))
  set("Function", styled({ fg = c.blue }, config.styles.functions))
  set("Statement", { fg = c.magenta })
  set("Conditional", { fg = c.magenta })
  set("Repeat", { fg = c.magenta })
  set("Label", { fg = c.magenta })
  set("Operator", { fg = c.cyan })
  set("Keyword", styled({ fg = c.bright_magenta }, config.styles.keywords))
  set("Exception", { fg = c.red })
  set("PreProc", { fg = c.cyan })
  set("Include", { fg = c.blue })
  set("Define", { fg = c.magenta })
  set("Macro", { fg = c.magenta })
  set("PreCondit", { fg = c.cyan })
  set("Type", { fg = c.bright_yellow })
  set("StorageClass", { fg = c.bright_yellow })
  set("Structure", { fg = c.bright_yellow })
  set("Typedef", { fg = c.bright_yellow })
  set("Special", { fg = c.cyan })
  set("SpecialChar", { fg = c.cyan })
  set("Tag", { fg = c.blue })
  set("Delimiter", { fg = c.fg_dim })
  set("SpecialComment", { fg = c.fg_muted, italic = true })
  set("Debug", { fg = c.red })
  set("Underlined", { fg = c.link, underline = true })
  set("Ignore", { fg = c.fg_muted })
  set("Error", { fg = c.red })
  set("Todo", { fg = c.bg, bg = c.yellow, bold = true })

  set("DiagnosticError", { fg = c.bright_red })
  set("DiagnosticWarn", { fg = c.bright_yellow })
  set("DiagnosticInfo", { fg = c.bright_blue })
  set("DiagnosticHint", { fg = c.bright_cyan })
  set("DiagnosticOk", { fg = c.bright_green })
  set("DiagnosticVirtualTextError", { fg = c.red, bg = bg_sidebar })
  set("DiagnosticVirtualTextWarn", { fg = c.yellow, bg = bg_sidebar })
  set("DiagnosticVirtualTextInfo", { fg = c.blue, bg = bg_sidebar })
  set("DiagnosticVirtualTextHint", { fg = c.cyan, bg = bg_sidebar })
  set("DiagnosticUnderlineError", { sp = c.red, undercurl = true })
  set("DiagnosticUnderlineWarn", { sp = c.yellow, undercurl = true })
  set("DiagnosticUnderlineInfo", { sp = c.blue, undercurl = true })
  set("DiagnosticUnderlineHint", { sp = c.cyan, undercurl = true })

  set("DiffAdd", { fg = c.green, bg = bg_sidebar })
  set("DiffChange", { fg = c.blue, bg = bg_sidebar })
  set("DiffDelete", { fg = c.red, bg = bg_sidebar })
  set("DiffText", { fg = c.yellow, bg = c.bg_alt, bold = true })
  set("Added", { fg = c.green })
  set("Changed", { fg = c.blue })
  set("Removed", { fg = c.red })

  set("@comment", { link = "Comment" })
  set("@constant", { link = "Constant" })
  set("@constant.builtin", { fg = c.yellow, bold = true })
  set("@string", { link = "String" })
  set("@character", { link = "Character" })
  set("@number", { link = "Number" })
  set("@boolean", { link = "Boolean" })
  set("@function", { link = "Function" })
  set("@function.builtin", { fg = c.bright_blue })
  set("@function.call", { link = "Function" })
  set("@constructor", { fg = c.bright_yellow })
  set("@method", { link = "Function" })
  set("@method.call", { link = "Function" })
  set("@keyword", { link = "Keyword" })
  set("@keyword.function", { link = "Keyword" })
  set("@keyword.return", { fg = c.magenta })
  set("@conditional", { link = "Conditional" })
  set("@repeat", { link = "Repeat" })
  set("@operator", { link = "Operator" })
  set("@type", { link = "Type" })
  set("@type.builtin", { fg = c.bright_yellow, bold = true })
  set("@variable", styled({ fg = c.fg }, config.styles.variables))
  set("@variable.builtin", { fg = c.red })
  set("@property", { fg = c.cyan })
  set("@field", { fg = c.cyan })
  set("@parameter", { fg = c.fg_dim })
  set("@punctuation", { fg = c.fg_dim })
  set("@tag", { fg = c.blue })
  set("@tag.attribute", { fg = c.yellow })
  set("@tag.delimiter", { fg = c.fg_dim })

  set("GitSignsAdd", { fg = c.green, bg = bg })
  set("GitSignsChange", { fg = c.blue, bg = bg })
  set("GitSignsDelete", { fg = c.red, bg = bg })
  set("TelescopeNormal", { fg = c.fg, bg = bg_float })
  set("TelescopeBorder", { fg = c.bright_black, bg = bg_float })
  set("TelescopeSelection", { fg = c.fg, bg = c.bg_alt })
  set("TelescopeMatching", { fg = c.yellow, bold = true })
  set("WhichKey", { fg = c.blue })
  set("WhichKeyGroup", { fg = c.magenta })
  set("WhichKeyDesc", { fg = c.fg })
  set("WhichKeySeparator", { fg = c.fg_muted })
  set("CmpItemAbbr", { fg = c.fg })
  set("CmpItemAbbrDeprecated", { fg = c.fg_muted, strikethrough = true })
  set("CmpItemAbbrMatch", { fg = c.blue, bold = true })
  set("CmpItemKind", { fg = c.cyan })

  if config.terminal_colors then
    set_terminal_colors(c)
  end
end

return M
