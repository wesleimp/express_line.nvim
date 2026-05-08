local function setup_mode_highlights()
  local function get_fg(name)
    local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
    return hl.fg
  end

  local sl_bg = vim.api.nvim_get_hl(0, { name = "StatusLine", link = false }).bg
  local sl_bg_nc = vim.api.nvim_get_hl(0, { name = "StatusLineNC", link = false }).bg

  -- Active mode highlights (fg from StatusLine bg, bg from colorscheme semantic group, bold)
  local active_modes = {
    { "ElNormal", "Function" },
    { "ElInsert", "String" },
    { "ElVisual", "Type" },
    { "ElCommand", "Constant" },
    { "ElReplace", "DiagnosticError" },
    { "ElOther", "Special" },
  }

  for _, entry in ipairs(active_modes) do
    local name, source = entry[1], entry[2]
    vim.api.nvim_set_hl(0, name, { fg = sl_bg, bg = get_fg(source), bold = true })
  end

  -- Inactive variants (muted, using Comment fg and StatusLineNC bg)
  local comment_fg = get_fg("Comment")
  local inactive_groups = {
    "ElNormalInactive",
    "ElInsertInactive",
    "ElVisualInactive",
    "ElCommandInactive",
    "ElReplaceInactive",
    "ElOtherInactive",
  }

  for _, name in ipairs(inactive_groups) do
    vim.api.nvim_set_hl(0, name, { fg = comment_fg, bg = sl_bg_nc })
  end
end

setup_mode_highlights()

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("ElModeHighlights", { clear = true }),
  callback = setup_mode_highlights,
})
