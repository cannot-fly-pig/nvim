vim.fn['skkeleton#register_keymap']('input', '<NL>', '')
vim.fn['skkeleton#register_keymap']('henkan', '<NL>', '')

vim.fn['skkeleton#config']({globalDictionaries = {'/usr/share/skk/SKK-JISYO.L'}})
vim.keymap.set({ 'i', 'c' }, '<C-j>', '<Plug>(skkeleton-toggle)', { noremap = false })
vim.keymap.set('i', '<C-l>', 
  function()
    return '<Cmd>call ddc#map#manual_complete()<CR>'
  end
, { noremap = false, expr = true })
