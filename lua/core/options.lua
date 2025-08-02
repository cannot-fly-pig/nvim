local opt = vim.opt
opt.number = true

opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true
opt.wrap = true
opt.termguicolors = true
opt.autoread = true
opt.scrolloff = 8

vim.g.vsnip_snippet_dir = vim.fn.expand('~/.vsnip')

