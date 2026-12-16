return {
  {
    'nvim-lualine/lualine.nvim',
    dependencies = {
      'nvim-tree/nvim-web-devicons',
      'EdenEast/nightfox.nvim', -- lualine の前に colorschema が読み込まれていてほしい
      'stevearc/aerial.nvim',
    },
    lazy = false,
    priority = 500, -- nightfox より小さい値に設定して後に読み込む
    opts = {
      options = {
        globalstatus = true,
        disabled_filetypes = {
          winbar = {
            'dap-repl', -- 競合するので無効化する
          },
        },
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff', 'diagnostics' },
        lualine_c = {
          {
            'tabs',
            mode = 2,
          },
        },
        lualine_x = {
          'searchcount',
          { 'encoding', show_bomb = true },
          'fileformat',
          'filetype',
        },
        lualine_y = {
          {
            'lsp_status',
            ignore_lsp = {
              'harper_ls',
              'GitHub Copilot',
            },
          },
        },
        lualine_z = { 'location' },
      },
      winbar = {
        lualine_a = {
          {
            'filetype',
            icon_only = true,
            padding = { left = 1, right = 0 },
            separator = { left = '', right = '' },
          },
          {
            'filename',
            path = 1,
            padding = { left = 0, right = 1 },
          },
        },
        lualine_b = { 'aerial' },
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = {},
      },
      inactive_winbar = {
        lualine_a = {},
        lualine_b = {
          {
            'filetype',
            icon_only = true,
            padding = { left = 1, right = 0 },
            separator = { left = '', right = '' },
          },
          {
            'filename',
            path = 1,
            padding = { left = 0, right = 1 },
          },
        },
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = {},
      },
      extensions = {
        'aerial',
        'neo-tree',
        'quickfix',
      },
    },
  },

  {
    'stevearc/dressing.nvim',
    event = 'VeryLazy',
    config = true,
  },

  {
    'lukas-reineke/indent-blankline.nvim',
    main = 'ibl',
    event = 'VeryLazy',
    config = true,
  },

  {
    'kevinhwang91/nvim-hlslens',
    event = 'VeryLazy',
    config = true,
    keys = {
      {
        'n',
        [[<Cmd>execute('normal! ' . v:count1 . 'n')<CR><Cmd>lua require('hlslens').start()<CR>]],
        { silent = true },
      },
      {
        'N',
        [[<Cmd>execute('normal! ' . v:count1 . 'N')<CR><Cmd>lua require('hlslens').start()<CR>]],
        { silent = true },
      },
      { '*', [[*<Cmd>lua require('hlslens').start()<CR>]], { silent = true } },
      { '#', [[#<Cmd>lua require('hlslens').start()<CR>]], { silent = true } },
      { 'g*', [[g*<Cmd>lua require('hlslens').start()<CR>]], { silent = true } },
      { 'g#', [[g#<Cmd>lua require('hlslens').start()<CR>]], { silent = true } },
      { '<space>l', ':noh<CR>', { silent = true } },
    },
  },
  {
    'petertriho/nvim-scrollbar',
    dependencies = {
      'kevinhwang91/nvim-hlslens',
      'lewis6991/gitsigns.nvim',
    },
    event = 'VeryLazy',
    config = function()
      require('scrollbar').setup({
        exclude = {
          filetypes = {
            cmp_docs = true,
            cmp_menu = true,
            noice = true,
            prompt = true,
            TelescopePrompt = true,
            ['dap-float'] = true,
            ['dap-repl'] = true,
            dapui_breakpoints = true,
            dapui_console = true,
            dapui_scopes = true,
            dapui_stacks = true,
            dapui_watches = true,
          },
        },
        providers = { gitsigns = true },
        scrollbar = {
          visibility = 'active',
          hide_if_all_visible = true,
        },
        minimap = {
          enabled = false,
        },
      })
    end,
  },
  {
    'numToStr/FTerm.nvim',
    event = 'VeryLazy',
    opts = {
      border = 'single',
      dimensions = {
        height = 0.9,
        width = 0.9,
      },
    },
    keys = {
      -- TODO: Alt を絡めたやつが効いてないかも
      { '<A-k>', '<CMD>lua require("FTerm").toggle()<CR>', { silent = true } },
      { '<A-k>', '<C-\\><C-n><CMD>lua require("FTerm").toggle()<CR>', { mode = 't', silent = true } },
    },
  },
}
