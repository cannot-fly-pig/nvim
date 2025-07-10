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

-- Tell vim-vsnip where to find snippets
vim.g.vsnip_snippet_dir = vim.fn.expand('~/.vsnip')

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

require('lazy').setup({
  {
    'shellRaining/hlchunk.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
  },
  { 'echasnovski/mini.nvim' },
  { 'echasnovski/mini.icons' },
  { 'navarasu/onedark.nvim' },
  { 'nvim-lualine/lualine.nvim' },
  { 'kylechui/nvim-surround' },
  { 'akinsho/bufferline.nvim' },
  { 'nvim-telescope/telescope.nvim' },
  { 'voldikss/vim-floaterm' },
  { 'kylechui/nvim-surround' },
  { 'cohama/lexima.vim' },
  { 'preservim/nerdcommenter' },
  { 'tpope/vim-repeat' },
  { 'akinsho/bufferline.nvim' },
  { 'lewis6991/gitsigns.nvim' },
  { 'lervag/vimtex',
    init = function()
      vim.g.vimtex_view_method = 'zathura'
      vim.g.vimtex_quickfix_open_on_warning = 0
      vim.g.vimtex_view_general_options = "-x \"nvr +%{line} %{input}\" --synctex-forward @line:0:@tex @pdf"
    end
  },
  { 'vim-denops/denops.vim' },
  { 
    'Shougo/ddc.vim',
    dependencies = {
      'Shougo/pum.vim',
      'Shougo/ddc-ui-pum',
      'Shougo/ddc-source-around',
      'Shougo/ddc-matcher_head',
      'LumaKernel/ddc-source-file',
      'tani/ddc-fuzzy',
      'uga-rosa/ddc-source-nvim-lua',
      'Shougo/ddc-source-lsp',
      'neovim/nvim-lspconfig',
      'matsui54/denops-popup-preview.vim',
      'matsui54/ddc-buffer',
      'hrsh7th/vim-vsnip',
      'uga-rosa/ddc-source-vsnip',
      'vim-skk/skkeleton',
     },
  },
  { "delphinus/skkeleton_indicator.nvim", opts = {} },
  { 
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    dependencies = {
      'nvim-treesitter/nvim-treesitter-textobjects',
      'nvim-treesitter/nvim-treesitter-context',
    },
    main = 'nvim-treesitter.configs',
    opts = {
      ensure_installed = {'c', 'lua', 'vim', 'vimdoc', 'typescript', 'latex'},
      highlight = { enabale = true },
    }
  }
})

require('hlchunk').setup({
  chunk = {
    enable = true
  },
  indent = {
    enable = true
  },
  line_num = {
    enable = true
  },
  blank = {
    enable = true
  },
})

require('mini.files').setup({
  mappings = {
    go_in_plus = '<CR>';
  }
})

require('mini.icons').setup()

require('onedark').load()

require('lualine').setup()

require('nvim-surround').setup()

require('bufferline').setup()

require('nvim-treesitter').setup()

vim.fn['vimtex#init']()

local capabilities = require("ddc_source_lsp").make_client_capabilities()

vim.lsp.config("texlab", {
  capabilities = capabilities
})

vim.lsp.enable("texlab")


vim.lsp.config("clangd", {
  capabilities = capabilities
})

vim.lsp.enable("clangd")

-- ts_ls
vim.lsp.config("ts_ls", {
  root_markers = {
    'package.json'
  },
  workspace_required = true,
  capabilities = capabilities,
})

vim.lsp.enable("ts_ls")

vim.lsp.config("denols", {
  root_markers = {
    'deno.json',
    'deno.jsonc',
    'deps.ts',
    'deno.lock'
  },
  workspace_required = true,
  capabilities = capabilities,
})

vim.lsp.enable("denols")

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
vim.keymap.set('t', '<ESC>', '<cmd>FloatermToggle<cr>')
vim.keymap.set('t', '<C-n>', '<cmd>FloatermNew<cr>')
vim.keymap.set('t', '<C-q>', '<cmd>FloatermKill<cr>')
vim.keymap.set('t', '<C-h>', '<cmd>FloatermPrev<cr>')
vim.keymap.set('t', '<C-l>', '<cmd>FloatermNext<cr>')

vim.keymap.set('n', '<C-h>', '<cmd>bprev<cr>')
vim.keymap.set('n', '<C-l>', '<cmd>bnext<cr>')
vim.keymap.set('n', '<C-q>', '<cmd>bdelete<cr>')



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


local function get_visual_lines(opts)
  if vim.fn.mode() == 'n' then
    return vim.fn.getline(opts.line1, opts.line2)
  else
    local lines = vim.fn.getregion(vim.fn.getpos('v'), vim.fn.getpos('.'), { type = vim.fn.mode() })
    vim.cmd([[ execute "normal! \<ESC>" ]])
    return lines
  end
end

local function copy_visual_lines(opts)
  local text = vim.fn.join(get_visual_lines(opts) or {}, '\n')
  local copyFile = io.open('/tmp/copy.txt', "w")
  if copyFile then
    copyFile:write(text)
    copyFile:close()
  end
  io.popen('cat /tmp/copy.txt | iconv -t sjis | /mnt/c/windows/system32/clip.exe')
end

local function tag_func(opts)
  local word = vim.fn.expand('<cword>')
end

vim.api.nvim_create_user_command('CopyVisualLines', function(opts)
  copy_visual_lines(opts)
end, {
  range = 0,
})

vim.keymap.set('v', '<C-y>', copy_visual_lines)
vim.keymap.set('n', '<C-y>', copy_visual_lines)

vim.keymap.set('n', '<C-j>', tag_func)

vim.diagnostic.config {
  severity_sort = true,
  float = {
    border = 'single',
    title = '',
    header = {},
    suffix = {},
    format = function(diag)
      if diag.code then
        return string.format('[%s](%s): %s', diag.source, diag.code, diag.message)
      else
        return string.format('[%s]: %s', diag.source, diag.message)
      end
    end,
  },
}

local function on_cursor_hold()
  if vim.lsp.status() then
    vim.diagnostic.open_float()
  end
end

local diagnostic_hover_augroup_name = "lspconfig-diagnostic"
vim.api.nvim_set_option('updatetime', 200)
vim.api.nvim_create_augroup(diagnostic_hover_augroup_name, { clear = true })
vim.api.nvim_create_autocmd({ "CursorHold" }, { group = diagnostic_hover_augroup_name, callback = on_cursor_hold })

vim.keymap.set('n', '<leader>ll', '<Cmd>VimtexCompile<CR>')
vim.keymap.set('n', '<C-j>', '<Cmd>VimtexView<CR>')

vim.fn['skkeleton#register_keymap']('input', '<NL>', '')
vim.fn['skkeleton#register_keymap']('henkan', '<NL>', '')

vim.fn['skkeleton#config']({globalDictionaries = {'/usr/share/skk/SKK-JISYO.L'}})
vim.keymap.set({ 'i', 'c' }, '<C-j>', '<Plug>(skkeleton-toggle)', { noremap = false })
vim.keymap.set('i', '<C-l>', 
  function()
    return '<Cmd>call ddc#map#manual_complete()<CR>'
  end
, { noremap = false, expr = true })

local template_augroup_name = "template"
vim.api.nvim_create_augroup(template_augroup_name, { clear = true })
vim.api.nvim_create_autocmd({ 'BufNewFile' }, { group = template_augroup_name,  pattern = '*.tex', command = "execute '0r ' . fnameescape(stdpath('config') . '/template/template.tex')",})

