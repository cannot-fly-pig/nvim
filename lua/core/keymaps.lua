local opts = { noremap = true, silent = true }
vim.g.mapleader = ' '
vim.keymap.set('n', '<leader>m', '<cmd>lua MiniFiles.open()<cr>', { noremap = true, silent = true, desc = 'File explorer (mini.files)' })

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

vim.keymap.set('n', '<c-t>', '<Cmd>ToggleTerm<CR>', { silent = true })
vim.keymap.set('t', '<c-t>', '<Cmd>ToggleTerm<CR>', { silent = true })

vim.keymap.set('n', '<C-h>', '<cmd>bprev<cr>')
vim.keymap.set('n', '<C-l>', '<cmd>bnext<cr>')
vim.keymap.set('n', '<C-q>', '<cmd>bdelete<cr>')

vim.keymap.set('v', '<C-y>', '<cmd>CopyVisualLines<cr>')
vim.keymap.set('n', '<C-y>', '<cmd>CopyVisualLines<cr>')

vim.keymap.set('n', '<C-j>', '<cmd>VimtexView<cr>')

vim.keymap.set('n', '<leader>ll', '<Cmd>VimtexCompile<CR>', { desc = 'Vimtex compile' })

vim.keymap.set('n', '<leader>fl', '<Cmd>lua MiniFiles.open()<CR>', { desc = 'File explorer (mini.files)' })

vim.keymap.set('n', '<leader>lj', '<cmd>lua vim.lsp.buf.references()<CR>', { desc = 'LSP references' })
vim.keymap.set('n', '<leader>lf', '<cmd>lua vim.lsp.buf.code_action()<CR>', { desc = 'LSP code action' })

vim.keymap.set('n', 'ff', '<cmd>FuzzyMotion<CR>')

