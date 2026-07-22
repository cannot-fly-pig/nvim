return {
  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {},
  },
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
    dependencies ={
      'archibate/lualine-time'
    },
    config = function()
      require('lualine').setup({
        options = {

            theme = 'auto',
        },
        sections = {
            lualine_a = {'mode'},
            lualine_b = {'branch', 'diff', 'diagnostics'},
            lualine_c = {'filename'},
            lualine_x = {'cdate', 'ctime'},
            lualine_y = {'progress'},
            lualine_z = {'location'},
        },
        inactive_sections = {
            lualine_a = {},
            lualine_b = {},
            lualine_c = {'filename'},
            lualine_x = {'location'},
            lualine_y = {},
            lualine_z = {},
        },
        tabline = {},
        winbar = {},
        inactive_winbar = {},
        extensions = {}
      })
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
  { 'cohama/lexima.vim' },
  { 'preservim/nerdcommenter' },
  { 'tpope/vim-repeat' },
  { 'lewis6991/gitsigns.nvim' },
  {
    'sindrets/diffview.nvim',
    cmd = { 'DiffviewOpen', 'DiffviewClose', 'DiffviewFileHistory' },
  },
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
      ensure_installed = {'c', 'cpp', 'lua', 'vim', 'vimdoc', 'typescript', 'tsx', 'rust', 'c_sharp', 'latex'},
      -- vimtex's own syntax handling conflicts with treesitter latex highlighting
      highlight = { enable = true, disable = { 'latex' } },
    },
  },
  {
    'matsui54/denops-signature_help',
    init = function()
      vim.g.signature_help_config = { contentsStyle = 'full', viewStyle = 'floating' }
    end,
    config = function()
      vim.fn['signature_help#enable']()
    end
  },
  {'akinsho/toggleterm.nvim', version = "*",
  config = function()
    require("toggleterm").setup({
      direction = 'float',
      float_opts = {
        border = 'curved',
        winblend = 30,
        height = 45,
        width = 180,
      }
    })
    vim.keymap.set('t', '<ESC>', [[<C-\><C-n>]], { silent = true })
  end, 
  },
  {'tversteeg/registers.nvim', opts={}},
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "VeryLazy",
    config = function()
        require("tiny-inline-diagnostic").setup()
    end,
  },
  { 
    'lambdalisue/kensaku.vim', 
    dependencies = {
      'lambdalisue/kensaku-command.vim',
      'lambdalisue/kensaku-search.vim',
      'yuki-yano/fuzzy-motion.vim',
    },
    config = function()
      vim.api.nvim_set_keymap(
        'c',
        '<CR>',
        '<Plug>(kensaku-search-replace)<CR>',
        { noremap = true, silent = true }
      )
    end
  },
  { 'psliwka/vim-smoothie' }
}
