-- Reload files changed outside Neovim (for example by another editor or tool).
-- Useful when this config is used mainly for viewing.

vim.o.autoread = true

local function checktime()
  if vim.fn.mode() ~= 'c' and vim.fn.getcmdwintype() == '' then pcall(vim.cmd.checktime) end
end

vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter' }, {
  group = vim.api.nvim_create_augroup('auto-reload', { clear = true }),
  callback = checktime,
})

vim.uv.new_timer():start(1000, 1000, vim.schedule_wrap(checktime))

vim.api.nvim_create_autocmd('FileChangedShellPost', {
  group = 'auto-reload',
  callback = function(event) vim.notify('已重新加载: ' .. vim.fn.fnamemodify(event.file, ':~:.'), vim.log.levels.INFO) end,
})
