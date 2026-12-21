-- Viewing layout and typography for reading code and Markdown.

vim.o.linebreak = true
vim.o.laststatus = 3

-- Keep neo-tree sidebar colors after any colorscheme reload. github-theme also
-- sets these groups, but custom plugin load order is unspecified.
local sidebar_bg = '#f6f8fa'
local sidebar_fg = '#1f2328'
local border = '#d0d7de'

local function apply_sidebar_highlights()
  if vim.g.colors_name ~= 'github_light' then return end

  vim.api.nvim_set_hl(0, 'NeoTreeNormal', { fg = sidebar_fg, bg = sidebar_bg })
  vim.api.nvim_set_hl(0, 'NeoTreeNormalNC', { fg = sidebar_fg, bg = sidebar_bg })
  vim.api.nvim_set_hl(0, 'NeoTreeEndOfBuffer', { fg = sidebar_bg, bg = sidebar_bg })
  vim.api.nvim_set_hl(0, 'NeoTreeSignColumn', { fg = '#656d76', bg = sidebar_bg })
  vim.api.nvim_set_hl(0, 'NeoTreeWinSeparator', { fg = border, bg = sidebar_bg })
  vim.api.nvim_set_hl(0, 'WinSeparator', { fg = border })
end

vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('viewing-sidebar-highlights', { clear = true }),
  callback = apply_sidebar_highlights,
})

apply_sidebar_highlights()
