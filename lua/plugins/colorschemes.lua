return {
  -- {
  --   "xiantang/darcula-dark.nvim",
  --   config = function()
  --     require("darcula").setup({
  --       override = function(c)
  --         return {
  --           -- dark = "#10111a"
  --         }
  --       end
  --     })
  --   end
  -- },
  -- {
  --   "mhartington/oceanic-next",
  --   lazy = false,    -- load during startup (recommended for colorschemes)
  --   priority = 1000, -- load before most other plugins
  --   config = function()
  --     vim.cmd("syntax enable")
  --     vim.opt.termguicolors = true
  --     vim.cmd("colorscheme OceanicNext")
  --   end,
  -- },
  -- {
  --   "folke/tokyonight.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   opts = {},
  --   config = function()
  --     vim.cmd("colorscheme tokyonight-night")
  --   end
  -- },
  -- {
  --   "xeind/nightingale.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   config = function()
  --     require("nightingale").setup({
  --       transparent = false, -- set to true for transparent background
  --     })
  --     vim.cmd("colorscheme lightingale")
  --   end,
  -- },
  -- {
  --   "cocopon/iceberg.vim",
  --   lazy = false,
  --   config = function()
  --     vim.cmd('colorscheme iceberg')
  --   end,
  -- }
{
  'kungfusheep/mfd.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd('colorscheme mfd-lumon')

    local hl = vim.api.nvim_set_hl

    local string_color = '#5AD8AA'

    hl(0, 'String',  { fg = string_color })
    hl(0, '@string', { fg = string_color })

    local func = '#D8AA5A'

    -- definitions
    hl(0, '@function',           { fg = func, bold = true })
    hl(0, '@method',             { fg = func, bold = true })
    hl(0, '@constructor',        { fg = func, bold = true })

    -- calls
    hl(0, '@function.call',      { fg = func })
    hl(0, '@method.call',        { fg = func })

    -- LSP
    hl(0, '@lsp.type.function',  { fg = func, bold = true })
    hl(0, '@lsp.type.method',    { fg = func, bold = true })
  end,
}
  -- {
  --   "armannikoyan/rusty",
  --   lazy = false,
  --   priority = 1000,
  --   opts = {
  --     italic_comments = true,
  --     underline_current_line = true,
  --   },
  --   config = function(_, opts)
  --     require("rusty").setup(opts)
  --     vim.cmd("colorscheme rusty")
  --   end,
  -- }
  -- {
  --   'projekt0n/github-nvim-theme',
  --   name = 'github-theme',
  --   lazy = false,    -- make sure we load this during startup if it is your main colorscheme
  --   priority = 1000, -- make sure to load this before all the other start plugins
  --   config = function()
  --     require('github-theme').setup({
  --       -- ...
  --     })
  --
  --     vim.cmd('colorscheme github_dark_default')
  --   end,
  -- }
  -- {
  --   "catppuccin/nvim",
  --   name = "catppuccin",
  --   priority = 1000,
  --   config = function()
  --     require("catppuccin").setup({
  --       flavour = "mocha", -- latte, frappe, macchiato, mocha
  --       transparent_background = true,
  --       term_colors = true,
  --       integrations = {
  --         nvimtree = true,
  --         telescope = true,
  --         treesitter = true,
  --         bufferline = true,
  --         lsp_trouble = true,
  --       },
  --     })
  --   end,
  -- },
  -- {
  --   "AlexvZyl/nordic.nvim",
  --   lazy = false,
  --   config = function()
  --     require("nordic").setup({
  --       -- transparent_bg = true, -- THIS is the key
  --     })
  --
  --     -- vim.cmd.colorscheme("nordic")
  --     -- Window split separators
  --     vim.api.nvim_set_hl(0, "WinSeparator", {
  --       fg = "#4C566A", -- nordic gray
  --       bg = "none",
  --     })
  --
  --     -- For older Neovim compatibility
  --     vim.api.nvim_set_hl(0, "VertSplit", {
  --       fg = "#4C566A",
  --       bg = "none",
  --     })
  --
  --     vim.api.nvim_set_hl(0, "Visual", {
  --       bg = "#2E3440", -- nordic dark gray
  --       fg = "none",
  --     })
  --
  --     vim.api.nvim_set_hl(0, "VisualNOS", {
  --       bg = "#434C5E",
  --     })
  --     vim.api.nvim_set_hl(0, "CursorLine", {
  --       bg = "#2E3440",
  --     })
  --     vim.opt.cursorline = true
  --     vim.cmd.colorscheme("nordic")
  --   end,
  -- },
  -- {
  --   'maxmx03/solarized.nvim',
  --   lazy = false,
  --   priority = 1000,
  --   ---@type solarized.config
  --   opts = {},
  --   config = function(_, opts)
  --     vim.o.termguicolors = true
  --     vim.o.background = 'dark'
  --     require('solarized').setup(opts)
  --     vim.cmd.colorscheme 'solarized'
  --   end,
  -- }
  -- {
  --   "ellisonleao/gruvbox.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   config = function()
  --     vim.opt.cursorline = true
  --     vim.o.background = "dark"
  --
  --     vim.cmd.colorscheme("gruvbox")
  --   end,
  -- },
  -- {
  --   "webhooked/kanso.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   config = function()
  --     vim.cmd.colorscheme("kanso")
  --   end
  -- },
  -- {
  --   "vague-theme/vague.nvim",
  --   lazy = false,    -- make sure we load this during startup if it is your main colorscheme
  --   priority = 1000, -- make sure to load this before all the other plugins
  --   config = function()
  --     -- NOTE: you do not need to call setup if you don't want to.
  --     require("vague").setup({
  --       -- optional configuration here
  --     })
  --     vim.cmd("colorscheme vague")
  --   end
  -- },
}
