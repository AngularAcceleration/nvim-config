 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#23211a',
    base01 = '#2f2b22',
    base02 = '#3c372a',
    base03 = '#6f6b5f',
    base04 = '#b6b4af',
    base05 = '#f3f2f2',
    base06 = '#f3f2f2',
    base07 = '#f3f2f2',
    base08 = '#fd4663',
    base09 = '#89c270',
    base0A = '#b4c76b',
    base0B = '#d7b975',
    base0C = '#b5d9a6',
    base0D = '#decba1',
    base0E = '#d0dca3',
    base0F = '#e3eac8',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f3f2f2',          bg = '#23211a' })
  hi('TelescopeBorder',         { fg = '#6f6b5f',             bg = '#23211a' })
  hi('TelescopePromptNormal',   { fg = '#f3f2f2',          bg = '#23211a' })
  hi('TelescopePromptBorder',   { fg = '#6f6b5f',             bg = '#23211a' })
  hi('TelescopePromptPrefix',   { fg = '#d7b975',             bg = '#23211a' })
  hi('TelescopePromptCounter',  { fg = '#b6b4af',  bg = '#23211a' })
  hi('TelescopePromptTitle',    { fg = '#23211a',             bg = '#d7b975' })
  hi('TelescopePreviewTitle',   { fg = '#23211a',             bg = '#b4c76b' })
  hi('TelescopeResultsTitle',   { fg = '#23211a',             bg = '#89c270' })
  hi('TelescopeSelection',      { fg = '#f3f2f2',          bg = '#3c372a' })
  hi('TelescopeSelectionCaret', { fg = '#d7b975',             bg = '#3c372a' })
  hi('TelescopeMatching',       { fg = '#d7b975',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f3f2f2',          bg = '#23211a' })
  hi('MiniPickBorder',         { fg = '#6f6b5f',             bg = '#23211a' })
  hi('MiniPickPrompt',   { fg = '#f3f2f2',          bg = '#23211a' })
  hi('MiniPickPromptPrefix',   { fg = '#d7b975',             bg = '#23211a' })
  hi('MiniPickBorderText',    { fg = '#23211a',             bg = '#d7b975' })
  hi('MiniPickMatchCurrent',      { fg = '#f3f2f2',          bg = '#3c372a' })
  hi('MiniPickPromptCaret', { fg = '#d7b975',             bg = '#3c372a' })
  hi('MiniPickMatchRanges',       { fg = '#d7b975',             bold = true })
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
