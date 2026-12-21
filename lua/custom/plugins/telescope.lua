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
