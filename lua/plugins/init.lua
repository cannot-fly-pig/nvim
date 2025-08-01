return {
  {
    'shellRaining/hlchunk.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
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
    end,
  },
  { 
    'echasnovski/mini.nvim',
    config = function()
      require('mini.files').setup({
        mappings = {
          go_in_plus = '<CR>';
        }
      })
    end,
  },
  { 
    'echasnovski/mini.icons',
    config = function()
      require('mini.icons').setup()
    end,
  },
  { 
    'navarasu/onedark.nvim',
    config = function()
      require('onedark').load()
    end,
  },
  { 
    'nvim-lualine/lualine.nvim',
    config = function()
      require('lualine').setup()
    end,
  },
  { 
    'kylechui/nvim-surround',
    config = function()
      require('nvim-surround').setup()
    end,
  },
  { 
    'akinsho/bufferline.nvim',
    config = function()
      require('bufferline').setup()
    end,
  },
  { 'nvim-telescope/telescope.nvim' },
  { 'voldikss/vim-floaterm' },
  { 'cohama/lexima.vim' },
  { 'preservim/nerdcommenter' },
  { 'tpope/vim-repeat' },
  { 'lewis6991/gitsigns.nvim' },
  { 
    'lervag/vimtex',
    init = function()
      vim.g.vimtex_view_method = 'zathura'
      vim.g.vimtex_quickfix_open_on_warning = 0
      vim.g.vimtex_view_general_options = "-x \"nvr +%{line} %{input}\" --synctex-forward @line:0:@tex @pdf"
    end,
    config = function()
      vim.fn['vimtex#init']()
    end,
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
      'delphinus/ddc-treesitter',
     },
  },
  { "delphinus/skkeleton_indicator.nvim", opts = {} },
  { 
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    dependencies = {
      'nvim-treesitter/nvim-treesitter-textobjects',
      { 'nvim-treesitter/nvim-treesitter-context', opts= { enable = true } },
    },
    main = 'nvim-treesitter.configs',
    opts = {
      ensure_installed = {'c', 'lua', 'vim', 'vimdoc', 'typescript', 'latex'},
      highlight = { enabale = true },
    },
    config = function()
      require('nvim-treesitter').setup()
    end,
  },
  {
    'matsui54/denops-signature_help',
    init = function()
      vim.g.signature_help_config = { contentsStyle = 'full', viewStyle = 'floating' }
    end,
    config = function()
      vim.fn['signature_help#enable']()
    end
  }
}
