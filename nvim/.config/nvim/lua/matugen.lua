 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#1a1111',
    base01 = '#271d1d',
    base02 = '#322827',
    base03 = '#a08c8c',
    base04 = '#d7c1c1',
    base05 = '#f0dede',
    base06 = '#f0dede',
    base07 = '#f0dede',
    base08 = '#ffb4ab',
    base09 = '#e5c18d',
    base0A = '#e6bdbc',
    base0B = '#ffb3b3',
    base0C = '#e5c18d',
    base0D = '#ffb3b3',
    base0E = '#e6bdbc',
    base0F = '#ffdad9',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f0dede',          bg = '#1a1111' })
  hi('TelescopeBorder',         { fg = '#a08c8c',             bg = '#1a1111' })
  hi('TelescopePromptNormal',   { fg = '#f0dede',          bg = '#1a1111' })
  hi('TelescopePromptBorder',   { fg = '#a08c8c',             bg = '#1a1111' })
  hi('TelescopePromptPrefix',   { fg = '#ffb3b3',             bg = '#1a1111' })
  hi('TelescopePromptCounter',  { fg = '#d7c1c1',  bg = '#1a1111' })
  hi('TelescopePromptTitle',    { fg = '#1a1111',             bg = '#ffb3b3' })
  hi('TelescopePreviewTitle',   { fg = '#1a1111',             bg = '#e6bdbc' })
  hi('TelescopeResultsTitle',   { fg = '#1a1111',             bg = '#e5c18d' })
  hi('TelescopeSelection',      { fg = '#f0dede',          bg = '#322827' })
  hi('TelescopeSelectionCaret', { fg = '#ffb3b3',             bg = '#322827' })
  hi('TelescopeMatching',       { fg = '#ffb3b3',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f0dede',          bg = '#1a1111' })
  hi('MiniPickBorder',         { fg = '#a08c8c',             bg = '#1a1111' })
  hi('MiniPickPrompt',   { fg = '#f0dede',          bg = '#1a1111' })
  hi('MiniPickPromptPrefix',   { fg = '#ffb3b3',             bg = '#1a1111' })
  hi('MiniPickBorderText',    { fg = '#1a1111',             bg = '#ffb3b3' })
  hi('MiniPickMatchCurrent',      { fg = '#f0dede',          bg = '#322827' })
  hi('MiniPickPromptCaret', { fg = '#ffb3b3',             bg = '#322827' })
  hi('MiniPickMatchRanges',       { fg = '#ffb3b3',             bold = true })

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
