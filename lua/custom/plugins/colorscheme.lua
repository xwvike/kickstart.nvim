-- GitHub Light colorscheme for a viewing-focused setup.
-- Replaces upstream kickstart's default tokyonight theme.

vim.pack.add { 'https://github.com/projekt0n/github-nvim-theme' }

require('github-theme').setup {
  options = {
    module_default = true, -- auto-enable sensible integrations for installed plugins
    styles = {
      comments = 'italic',
    },
  },
}

vim.cmd.colorscheme 'github_light'
