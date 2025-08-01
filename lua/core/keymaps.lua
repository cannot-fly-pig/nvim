local opts = { noremap = true, silent = true }
vim.g.mapleader = ' '
vim.keymap.set('n', '<leader>m', '<cmd>lua MiniFiles.open()<cr>', opts)

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

vim.keymap.set('n', '<leader>tt', '<cmd>FloatermToggle<cr>')
vim.keymap.set('n', '<leader>tn', '<cmd>FloatermToggle<cr>')
vim.keymap.set('t', '<C-n>', '<cmd>FloatermNew<cr>')
vim.keymap.set('t', '<C-q>', '<cmd>FloatermKill<cr>')
vim.keymap.set('t', '<C-h>', '<cmd>FloatermPrev<cr>')
vim.keymap.set('t', '<C-l>', '<cmd>FloatermNext<cr>')

vim.keymap.set('n', '<C-h>', '<cmd>bprev<cr>')
vim.keymap.set('n', '<C-l>', '<cmd>bnext<cr>')
vim.keymap.set('n', '<C-q>', '<cmd>bdelete<cr>')

vim.keymap.set('v', '<C-y>', '<cmd>CopyVisualLines<cr>')
vim.keymap.set('n', '<C-y>', '<cmd>CopyVisualLines<cr>')

vim.keymap.set('n', '<C-j>', '<cmd>VimtexView<cr>')

vim.keymap.set('n', '<leader>ll', '<Cmd>VimtexCompile<CR>')

vim.keymap.set('n', '<leader>fl', '<Cmd>lua MiniFiles.open()<CR>')
