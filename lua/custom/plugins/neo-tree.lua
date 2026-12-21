-- Neo-tree for browsing files while viewing code.
-- Adapted from this fork's previous lazy.nvim setup to upstream vim.pack.

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })
vim.keymap.set('n', '<leader>e', '<Cmd>Neotree toggle<CR>', { desc = 'Toggle NeoTree', silent = true })

require('neo-tree').setup {
  filesystem = {
    filtered_items = {
      hide_dotfiles = false,
      hide_gitignored = false,
      never_show = { '.git', '.DS_Store' },
    },
    window = {
      mappings = {
        ['\\'] = 'close_window',
        ['P'] = { 'toggle_preview', config = { use_float = false } },
      },
    },
  },
}
