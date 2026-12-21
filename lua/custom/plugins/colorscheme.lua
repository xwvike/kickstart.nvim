-- GitHub Light colorscheme for a viewing-focused setup.
-- Replaces upstream kickstart's default tokyonight theme.

vim.pack.add { 'https://github.com/projekt0n/github-nvim-theme' }

-- Primer canvas.subtle / border.default, used so the neo-tree sidebar stays
-- distinct from the white editor background on github_light.
local sidebar_bg = '#f6f8fa'
local sidebar_fg = '#1f2328'
local border = '#d0d7de'

require('github-theme').setup {
  options = {
    module_default = true, -- auto-enable sensible integrations for installed plugins
    styles = {
      comments = 'italic',
    },
  },
  groups = {
    github_light = {
      NeoTreeNormal = { fg = sidebar_fg, bg = sidebar_bg },
      NeoTreeNormalNC = { fg = sidebar_fg, bg = sidebar_bg },
      NeoTreeEndOfBuffer = { fg = sidebar_bg, bg = sidebar_bg },
      NeoTreeSignColumn = { fg = '#656d76', bg = sidebar_bg },
      NeoTreeWinSeparator = { fg = border, bg = sidebar_bg },
      WinSeparator = { fg = border },
    },
  },
}

vim.cmd.colorscheme 'github_light'
