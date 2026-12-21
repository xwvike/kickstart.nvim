-- WeChat Mini Program sources reuse HTML, CSS, and JavaScript syntax.
-- Mapping these extensions lets Tree-sitter highlight them with the existing
-- html, css, and javascript parsers installed by this config.

vim.filetype.add {
  extension = {
    wxml = 'html',
    wxss = 'css',
    wxs = 'javascript',
  },
}
