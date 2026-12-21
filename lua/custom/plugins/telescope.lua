-- Viewing-focused Telescope defaults:
-- show hidden files in find_files, and ignore the .git/ directory.

require('telescope').setup {
  defaults = {
    file_ignore_patterns = { '%.git/' },
  },
  pickers = {
    find_files = { hidden = true },
  },
  extensions = {
    ['ui-select'] = { require('telescope.themes').get_dropdown() },
  },
}

pcall(require('telescope').load_extension, 'fzf')
pcall(require('telescope').load_extension, 'ui-select')

-- `<leader>g` is unused in init.lua; label the prefix so git pickers show up in which-key.
require('which-key').add {
  { '<leader>g', group = '[G]it' },
}

-- Open changed and untracked files with Telescope's live diff preview.
vim.keymap.set('n', '<leader>gs', require('telescope.builtin').git_status, { desc = '[G]it [S]tatus (changed files)' })
