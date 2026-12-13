-- ============================================================================
--  Ajustes visuales sobre el tema "minimalist"
--  minimalist es de 2017: no define colores para ventanas flotantes, LSP,
--  Tree-sitter ni plugins modernos, y algunos de sus grupos quedan invisibles
--  (guias de indentacion, menu de autocompletado sin fondo...).
--  Aqui se completan usando la MISMA paleta del tema.
-- ============================================================================
local M = {}

-- Paleta de minimalist
M.c = {
  bg = "#1C1C1C",
  bg_dark = "#121212",
  bg_float = "#232323",
  bg_sel = "#3A3A3A",
  border = "#4E4E4E",
  gray = "#5F5F5F",
  comment = "#585858",
  fg = "#EEEEEE",
  fg_dim = "#BCBCBC",
  red = "#D75F5F",
  orange = "#D7875F",
  yellow = "#D7AF5F",
  green = "#AFD787",
  cyan = "#87D7FF",
  blue = "#5FAFD7",
  purple = "#AF87D7",
}

function M.apply()
  local c = M.c
  local hl = function(group, opts) vim.api.nvim_set_hl(0, group, opts) end

  -- Interfaz general
  hl("SignColumn", { bg = c.bg }) -- quita la franja gris junto a los numeros
  hl("LineNr", { fg = c.gray, bg = c.bg })
  hl("CursorLineNr", { fg = c.yellow, bg = c.bg_dark, bold = true })
  hl("WinSeparator", { fg = c.border, bg = "NONE" })
  hl("VertSplit", { fg = c.border, bg = "NONE" })
  hl("EndOfBuffer", { fg = c.bg })
  hl("NonText", { fg = c.bg_sel })
  hl("Whitespace", { fg = c.bg_sel })
  hl("SpecialKey", { fg = c.bg_sel })
  hl("Search", { fg = c.bg, bg = c.yellow })
  hl("CurSearch", { fg = c.bg, bg = "#FFAF5F", bold = true })
  hl("IncSearch", { fg = c.bg, bg = "#FFAF5F", bold = true })
  hl("Substitute", { fg = c.bg, bg = c.red })
  hl("MatchParen", { fg = "#FFAF5F", bold = true, underline = true })
  hl("Visual", { bg = "#3A3A3A" })
  hl("Folded", { fg = c.gray, bg = c.bg_dark, italic = true })
  hl("Title", { fg = c.blue, bold = true })

  -- Ventanas flotantes y menus (autocompletado, hover, which-key, telescope...)
  hl("NormalFloat", { fg = c.fg, bg = c.bg_float })
  hl("FloatBorder", { fg = c.gray, bg = c.bg_float })
  hl("FloatTitle", { fg = c.yellow, bg = c.bg_float, bold = true })
  hl("Pmenu", { fg = c.fg_dim, bg = c.bg_float })
  hl("PmenuSel", { fg = c.fg, bg = c.bg_sel, bold = true })
  hl("PmenuSbar", { bg = c.bg_float })
  hl("PmenuThumb", { bg = c.gray })
  hl("PmenuMatch", { fg = c.blue, bold = true })
  hl("PmenuMatchSel", { fg = c.blue, bg = c.bg_sel, bold = true })

  -- Diffs (diffview, gitsigns, propuestas de Claude Code)
  hl("DiffAdd", { bg = "#2B3A1F" })
  hl("DiffChange", { bg = "#1F2B36" })
  hl("DiffText", { bg = "#005F87", bold = true })
  hl("DiffDelete", { fg = "#5F2B2B", bg = "#3A1F1F" })
  hl("Added", { fg = c.green })
  hl("Changed", { fg = c.yellow })
  hl("Removed", { fg = c.red })
  hl("GitSignsAdd", { fg = c.green, bg = c.bg })
  hl("GitSignsChange", { fg = c.yellow, bg = c.bg })
  hl("GitSignsDelete", { fg = c.red, bg = c.bg })

  -- Diagnosticos del LSP
  hl("DiagnosticError", { fg = c.red })
  hl("DiagnosticWarn", { fg = c.yellow })
  hl("DiagnosticInfo", { fg = c.blue })
  hl("DiagnosticHint", { fg = c.cyan })
  hl("DiagnosticOk", { fg = c.green })
  hl("DiagnosticVirtualTextError", { fg = c.red, bg = "#2A1C1C", italic = true })
  hl("DiagnosticVirtualTextWarn", { fg = c.yellow, bg = "#2A251C", italic = true })
  hl("DiagnosticVirtualTextInfo", { fg = c.blue, bg = "#1C232A", italic = true })
  hl("DiagnosticVirtualTextHint", { fg = c.cyan, bg = "#1C252A", italic = true })
  hl("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
  hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.yellow })
  hl("DiagnosticUnderlineInfo", { undercurl = true, sp = c.blue })
  hl("DiagnosticUnderlineHint", { undercurl = true, sp = c.cyan })
  hl("LspReferenceText", { bg = "#2E2E2E" })
  hl("LspReferenceRead", { bg = "#2E2E2E" })
  hl("LspReferenceWrite", { bg = "#2E2E2E", underline = true })
  hl("LspInlayHint", { fg = c.gray, bg = c.bg_dark, italic = true })
  hl("LspSignatureActiveParameter", { fg = c.yellow, bold = true })

  -- Tree-sitter: mapea los grupos modernos a los colores de minimalist
  hl("@variable", { fg = c.fg })
  hl("@variable.builtin", { fg = c.orange, italic = true })
  hl("@variable.parameter", { fg = c.fg_dim, italic = true })
  hl("@variable.member", { fg = c.cyan })
  hl("@property", { fg = c.cyan })
  hl("@constant", { fg = c.purple })
  hl("@constant.builtin", { fg = c.orange })
  hl("@module", { fg = c.yellow })
  hl("@string", { fg = c.green })
  hl("@string.escape", { fg = c.cyan })
  hl("@string.regexp", { fg = c.cyan })
  hl("@character", { fg = c.green })
  hl("@number", { fg = c.orange })
  hl("@boolean", { fg = c.orange })
  hl("@function", { fg = c.blue })
  hl("@function.builtin", { fg = c.blue, italic = true })
  hl("@function.call", { fg = c.blue })
  hl("@function.method", { fg = c.blue })
  hl("@function.method.call", { fg = c.blue })
  hl("@constructor", { fg = c.yellow })
  hl("@keyword", { fg = c.purple })
  hl("@keyword.function", { fg = c.purple, italic = true })
  hl("@keyword.return", { fg = c.red })
  hl("@keyword.conditional", { fg = c.purple })
  hl("@keyword.repeat", { fg = c.purple })
  hl("@keyword.import", { fg = c.red })
  hl("@keyword.exception", { fg = c.red })
  hl("@operator", { fg = c.cyan })
  hl("@type", { fg = c.yellow })
  hl("@type.builtin", { fg = c.yellow, italic = true })
  hl("@attribute", { fg = c.purple })
  hl("@punctuation", { fg = c.fg_dim })
  hl("@punctuation.bracket", { fg = c.fg_dim })
  hl("@punctuation.delimiter", { fg = c.fg_dim })
  hl("@comment", { fg = c.comment, italic = true })
  hl("@tag", { fg = c.red })
  hl("@tag.attribute", { fg = c.yellow, italic = true })
  hl("@tag.delimiter", { fg = c.gray })
  hl("@markup.heading", { fg = c.blue, bold = true })
  hl("@markup.link", { fg = c.cyan, underline = true })
  hl("@markup.raw", { fg = c.green })
  hl("@markup.list", { fg = c.purple })
  hl("@markup.strong", { bold = true })
  hl("@markup.italic", { italic = true })

  -- Guias de indentacion (indent-blankline)
  hl("IblIndent", { fg = "#2E2E2E" })
  hl("IblScope", { fg = c.gray })

  -- Explorador (nvim-tree)
  hl("NvimTreeNormal", { fg = c.fg_dim, bg = c.bg_dark })
  hl("NvimTreeNormalNC", { fg = c.fg_dim, bg = c.bg_dark })
  hl("NvimTreeWinSeparator", { fg = c.bg_dark, bg = c.bg_dark })
  hl("NvimTreeEndOfBuffer", { fg = c.bg_dark, bg = c.bg_dark })
  hl("NvimTreeRootFolder", { fg = c.purple, bold = true })
  hl("NvimTreeFolderName", { fg = c.yellow })
  hl("NvimTreeOpenedFolderName", { fg = c.yellow, bold = true })
  hl("NvimTreeFolderIcon", { fg = c.yellow })
  hl("NvimTreeIndentMarker", { fg = c.bg_sel })
  hl("NvimTreeCursorLine", { bg = "#262626" })
  hl("NvimTreeGitDirtyIcon", { fg = c.yellow })
  hl("NvimTreeGitNewIcon", { fg = c.green })
  hl("NvimTreeGitDeletedIcon", { fg = c.red })

  -- Telescope
  hl("TelescopeNormal", { fg = c.fg_dim, bg = c.bg_float })
  hl("TelescopeBorder", { fg = c.gray, bg = c.bg_float })
  hl("TelescopePromptNormal", { fg = c.fg, bg = c.bg_float })
  hl("TelescopePromptBorder", { fg = c.yellow, bg = c.bg_float })
  hl("TelescopePromptTitle", { fg = c.bg, bg = c.yellow, bold = true })
  hl("TelescopePromptPrefix", { fg = c.yellow })
  hl("TelescopePreviewTitle", { fg = c.bg, bg = c.green, bold = true })
  hl("TelescopeResultsTitle", { fg = c.bg, bg = c.blue, bold = true })
  hl("TelescopeSelection", { fg = c.fg, bg = c.bg_sel, bold = true })
  hl("TelescopeSelectionCaret", { fg = c.yellow, bg = c.bg_sel })
  hl("TelescopeMatching", { fg = c.blue, bold = true })

  -- Autocompletado (blink.cmp)
  hl("BlinkCmpMenu", { link = "Pmenu" })
  hl("BlinkCmpMenuBorder", { link = "FloatBorder" })
  hl("BlinkCmpMenuSelection", { link = "PmenuSel" })
  hl("BlinkCmpDoc", { link = "NormalFloat" })
  hl("BlinkCmpDocBorder", { link = "FloatBorder" })
  hl("BlinkCmpSignatureHelpBorder", { link = "FloatBorder" })
  hl("BlinkCmpLabelMatch", { fg = c.blue, bold = true })
  hl("BlinkCmpLabelDeprecated", { fg = c.gray, strikethrough = true })
  hl("BlinkCmpKind", { fg = c.purple })

  -- which-key
  hl("WhichKey", { fg = c.yellow, bold = true })
  hl("WhichKeyGroup", { fg = c.blue })
  hl("WhichKeyDesc", { fg = c.fg_dim })
  hl("WhichKeySeparator", { fg = c.gray })
  hl("WhichKeyNormal", { bg = c.bg_float })
end

return M
