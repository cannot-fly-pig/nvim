vim.fn['popup_preview#enable']()

vim.fn['ddc#custom#load_config'](vim.fs.joinpath(vim.fn.stdpath('config'),'ddc', 'ddc.ts'))

vim.fn['ddc#enable']()


vim.keymap.set('i', '<TAB>', 
  function()
    if vim.fn['ddc#visible']() then
      return '<Cmd>call pum#map#insert_relative(1, "loop")<CR>'
    else
      return '<TAB>'
    end
  end
, { noremap = false, expr = true })

vim.keymap.set('i', '<S-TAB>', 
  function()
    if vim.fn['pum#visible']() then
      return '<Cmd>call pum#map#insert_relative(-1, "loop")<CR>'
    else
      return '<S-TAB>'
    end
  end
, { noremap = false, expr = true })
