 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#111318',
    base01 = '#1e2025',
    base02 = '#282a2f',
    base03 = '#8e9099',
    base04 = '#c4c6d0',
    base05 = '#e2e2e9',
    base06 = '#e2e2e9',
    base07 = '#e2e2e9',
    base08 = '#ffb4ab',
    base09 = '#ddbce0',
    base0A = '#bec6dc',
    base0B = '#aac7ff',
    base0C = '#ddbce0',
    base0D = '#aac7ff',
    base0E = '#bec6dc',
    base0F = '#dae2f9',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e2e2e9',          bg = '#111318' })
  hi('TelescopeBorder',         { fg = '#8e9099',             bg = '#111318' })
  hi('TelescopePromptNormal',   { fg = '#e2e2e9',          bg = '#111318' })
  hi('TelescopePromptBorder',   { fg = '#8e9099',             bg = '#111318' })
  hi('TelescopePromptPrefix',   { fg = '#aac7ff',             bg = '#111318' })
  hi('TelescopePromptCounter',  { fg = '#c4c6d0',  bg = '#111318' })
  hi('TelescopePromptTitle',    { fg = '#111318',             bg = '#aac7ff' })
  hi('TelescopePreviewTitle',   { fg = '#111318',             bg = '#bec6dc' })
  hi('TelescopeResultsTitle',   { fg = '#111318',             bg = '#ddbce0' })
  hi('TelescopeSelection',      { fg = '#e2e2e9',          bg = '#282a2f' })
  hi('TelescopeSelectionCaret', { fg = '#aac7ff',             bg = '#282a2f' })
  hi('TelescopeMatching',       { fg = '#aac7ff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e2e2e9',          bg = '#111318' })
  hi('MiniPickBorder',         { fg = '#8e9099',             bg = '#111318' })
  hi('MiniPickPrompt',   { fg = '#e2e2e9',          bg = '#111318' })
  hi('MiniPickPromptPrefix',   { fg = '#aac7ff',             bg = '#111318' })
  hi('MiniPickBorderText',    { fg = '#111318',             bg = '#aac7ff' })
  hi('MiniPickMatchCurrent',      { fg = '#e2e2e9',          bg = '#282a2f' })
  hi('MiniPickPromptCaret', { fg = '#aac7ff',             bg = '#282a2f' })
  hi('MiniPickMatchRanges',       { fg = '#aac7ff',             bold = true })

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
