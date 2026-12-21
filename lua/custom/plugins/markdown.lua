-- Render Markdown with headings, code blocks, tables, lists, and checkboxes.
-- Treesitter parsers and mini.icons are already provided by this config.

vim.pack.add { 'https://github.com/MeanderingProgrammer/render-markdown.nvim' }

require('render-markdown').setup {
  heading = {
    width = 'block',
    border = false,
  },
  code = {
    width = 'block',
    border = 'thin',
    language_icon = true,
    language_name = true,
  },
  bullet = {
    icons = { '●', '○', '◆', '◇' },
  },
  checkbox = {
    enabled = true,
  },
  pipe_table = {
    style = 'full',
    cell = 'padded',
  },
}

-- github_light links default heading backgrounds to Diff* groups, which is too
-- heavy for reading. Re-apply Primer-like colors after every colorscheme load.
local function apply_markdown_highlights()
  if vim.g.colors_name ~= 'github_light' then return end

  vim.api.nvim_set_hl(0, 'RenderMarkdownH1', { fg = '#0550ae', bold = true })
  vim.api.nvim_set_hl(0, 'RenderMarkdownH2', { fg = '#0969da', bold = true })
  vim.api.nvim_set_hl(0, 'RenderMarkdownH3', { fg = '#1f2328', bold = true })
  vim.api.nvim_set_hl(0, 'RenderMarkdownH4', { fg = '#1f2328', bold = true })
  vim.api.nvim_set_hl(0, 'RenderMarkdownH5', { fg = '#656d76', bold = true })
  vim.api.nvim_set_hl(0, 'RenderMarkdownH6', { fg = '#656d76', bold = true })
  vim.api.nvim_set_hl(0, 'RenderMarkdownH1Bg', { bg = '#ddf4ff' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownH2Bg', { bg = '#f6f8fa' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownH3Bg', { bg = '#f6f8fa' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownH4Bg', { bg = '#f6f8fa' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownH5Bg', { bg = '#f6f8fa' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownH6Bg', { bg = '#f6f8fa' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownCode', { bg = '#f6f8fa' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownCodeBorder', { bg = '#f6f8fa' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownCodeInline', { bg = '#eaeef2' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownTableHead', { fg = '#1f2328', bg = '#f6f8fa', bold = true })
  vim.api.nvim_set_hl(0, 'RenderMarkdownTableRow', { fg = '#1f2328' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownBullet', { fg = '#656d76' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownChecked', { fg = '#1a7f37' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownUnchecked', { fg = '#656d76' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownQuote', { fg = '#656d76' })
  vim.api.nvim_set_hl(0, 'RenderMarkdownDash', { fg = '#d0d7de' })
end

vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('viewing-markdown-highlights', { clear = true }),
  callback = apply_markdown_highlights,
})

apply_markdown_highlights()
