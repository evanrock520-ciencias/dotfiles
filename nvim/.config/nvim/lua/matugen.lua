 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#141318',
    base01 = '#201f24',
    base02 = '#2b292f',
    base03 = '#938f99',
    base04 = '#cac4cf',
    base05 = '#e6e1e9',
    base06 = '#e6e1e9',
    base07 = '#e6e1e9',
    base08 = '#ffb4ab',
    base09 = '#eeb8cb',
    base0A = '#cac3dc',
    base0B = '#ccbeff',
    base0C = '#eeb8cb',
    base0D = '#ccbeff',
    base0E = '#cac3dc',
    base0F = '#e7dff8',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e6e1e9',          bg = '#141318' })
  hi('TelescopeBorder',         { fg = '#938f99',             bg = '#141318' })
  hi('TelescopePromptNormal',   { fg = '#e6e1e9',          bg = '#141318' })
  hi('TelescopePromptBorder',   { fg = '#938f99',             bg = '#141318' })
  hi('TelescopePromptPrefix',   { fg = '#ccbeff',             bg = '#141318' })
  hi('TelescopePromptCounter',  { fg = '#cac4cf',  bg = '#141318' })
  hi('TelescopePromptTitle',    { fg = '#141318',             bg = '#ccbeff' })
  hi('TelescopePreviewTitle',   { fg = '#141318',             bg = '#cac3dc' })
  hi('TelescopeResultsTitle',   { fg = '#141318',             bg = '#eeb8cb' })
  hi('TelescopeSelection',      { fg = '#e6e1e9',          bg = '#2b292f' })
  hi('TelescopeSelectionCaret', { fg = '#ccbeff',             bg = '#2b292f' })
  hi('TelescopeMatching',       { fg = '#ccbeff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e6e1e9',          bg = '#141318' })
  hi('MiniPickBorder',         { fg = '#938f99',             bg = '#141318' })
  hi('MiniPickPrompt',   { fg = '#e6e1e9',          bg = '#141318' })
  hi('MiniPickPromptPrefix',   { fg = '#ccbeff',             bg = '#141318' })
  hi('MiniPickBorderText',    { fg = '#141318',             bg = '#ccbeff' })
  hi('MiniPickMatchCurrent',      { fg = '#e6e1e9',          bg = '#2b292f' })
  hi('MiniPickPromptCaret', { fg = '#ccbeff',             bg = '#2b292f' })
  hi('MiniPickMatchRanges',       { fg = '#ccbeff',             bold = true })

  -- Keep the terminal transparency. If Normal/NormalFloat keep an opaque
  -- background, snacks.nvim thinks the theme is opaque, draws a black
  -- backdrop behind the picker and its floating windows stop being transparent.
  for _, group in ipairs({
    'Normal',
    'NormalNC',
    'NormalFloat',
    'FloatBorder',
    'TelescopeNormal',
    'TelescopeBorder',
    'TelescopePromptNormal',
    'TelescopePromptBorder',
    'MiniPickNormal',
    'MiniPickBorder',
    'MiniPickPrompt',
  }) do
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    hl.bg = nil
    vim.api.nvim_set_hl(0, group, hl)
  end
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
