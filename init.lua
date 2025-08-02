local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',

    '--branch=stable', -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require('core.options')
require('core.autocmds')
require('core.utils')

require('lazy').setup(require('plugins'))

require('core.keymaps')

require('config.lsp')
require('config.ddc')
require('config.skkeleton')
