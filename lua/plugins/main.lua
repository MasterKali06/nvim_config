return {
  {
    "nvim-tree/nvim-web-devicons"
  },
  {
    "nvim-tree/nvim-tree.lua",
    config = function()
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1
      require("nvim-tree").setup({
        filters = {
          dotfiles = false,
        }
      })
    end
  },
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-ui-select.nvim", -- Add this
    },
    config = function()
      require("telescope").setup({
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown({}),
          },
        },
        defaults = {
          mappings = {
            i = {
              ["<C-q>"] = require("telescope.actions").send_to_qflist,
              ["<C-e>"] = function(prompt_bufnr)
                -- Edit selected file
                local entry = require("telescope.actions.state").get_selected_entry()
                if entry then
                  require("telescope.actions").close(prompt_bufnr)
                  vim.cmd("edit " .. entry.filename)
                end
              end,
            },
          },
        },
      })
      require("telescope").load_extension("ui-select")
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "lua", "python", "javascript", "typescript", "go" }, -- languages
        auto_install = true,
        highlight = { enable = true },
        indent = { enable = true },
        folding = { enable = true },
      })
    end,
  },

  {
    'stevearc/conform.nvim',
    config = function()
      require("conform").setup({
        formatters_by_ft = {
          css = {"prettier"},
          javascript = { "prettier" },
          javascriptreact = { "prettier" },
          typescript = { "prettier" },
          typescriptreact = { "prettier" },
          lua = { "stylua" },
          python = { "black", "isort" },
          go = { "gofumpt", "goimports" },
        },
        format_on_save = {
          timeout_ms = 500,
          lsp_fallback = true,
        },
      })
    end,
  },
  {
    "mfussenegger/nvim-lint",
    config = function()
      require("lint").linters_by_ft = {
        javascript = { "eslint" },
        javascriptreact = { "eslint" },
        typescript = { "eslint" },
        typescriptreact = { "eslint" },
        python = { "ruff" },
        go = { "golangcilint" },
      }

      vim.api.nvim_create_autocmd({ "BufWritePost", "BufEnter", "InsertLeave" }, {
        callback = function()
          require("lint").try_lint()
        end,
      })
      vim.diagnostic.config({
        virtual_text = false, -- Disable inline text that goes off-screen
        signs = true,
        severity_sort = true,
        float = {
          source = 'always',
          border = 'rounded',
          focusable = false,
          max_width = 80, -- Prevents float from going off-screen
          header = '',
          prefix = '',
        },
        update_in_insert = false,
      })

      -- Keymap to show diagnostic float
      vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Show diagnostic details' })

      vim.keymap.set('n', '<leader>c', function()
        local diag = vim.diagnostic.get_next() or vim.diagnostic.get_prev()
        if diag and diag.message then
          vim.fn.setreg('+', diag.message) -- Copy to system clipboard
          print("Copied diagnostic message to clipboard")
        end
      end, { desc = "Copy diagnostic message" })
    end
  },
  {
    "akinsho/bufferline.nvim",
    config = function()
      require("bufferline").setup({
        options = {
          offsets = {
            {
              filetype = "NvimTree",
              text = "File Explorer",
              highlight = "Directory",
              text_align = "left"
            }
          }
        },
        highlights = {
          fill = {
            bg = "none",
          },
          background = {
            bg = "none",
          },
          buffer_selected = {
            fg = "#ECEFF4", -- nordic white
            bg = "none",
            bold = true,
          },
          buffer_visible = {
            fg = "#D8DEE9",
            bg = "none",
          },
          separator = {
            fg = "#4C566A",
            bg = "none",
          },
          separator_selected = {
            fg = "#81A1C1",
            bg = "none",
          },
          indicator_selected = {
            fg = "#81A1C1",
            bg = "none",
          },
        },
      })
    end,
    diagnostics_indicator = function(count, level, diagnostics_dict, context)
      local s = " "
      for e, n in pairs(diagnostics_dict) do
        local sym = e == "error" and " "
            or (e == "warning" and " " or " ")
        s = s .. n .. sym
      end
      return s
    end
  },
  {
    'goolord/alpha-nvim',
    config = function()
      local alpha = require('alpha')
      local dashboard = require('alpha.themes.dashboard')

      alpha.setup(dashboard.config)
    end,
  },
  {
    'windwp/nvim-autopairs',
    event = "InsertEnter",
    dependencies = { 'hrsh7th/nvim-cmp' },
    config = function()
      require('nvim-autopairs').setup({})
      require('nvim-autopairs').enable()
    end,
  },
  {
    'abecodes/tabout.nvim',
    config = true,
  },
  {
    'akinsho/toggleterm.nvim',
    config = function()
      require('toggleterm').setup({
        terminal_mappings = true,
      })
    end,
  },
  {
    'windwp/nvim-ts-autotag',
    config = function()
      require('nvim-ts-autotag').setup()
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      require("lualine").setup({
        options = {
          -- theme = "nordic",
          component_separators = "",
          section_separators = "",
          globalstatus = true,
          transparent = true,
          disabled_filetypes = {
            statusline = { "NvimTree", "alpha" },
          },
        },
        sections = {
          lualine_a = {
            { "mode", color = { fg = "#2E3440", bg = "#88C0D0", gui = "bold" } },
          },
          lualine_b = {
            { "branch", color = { fg = "#81A1C1", bg = "none" } },
          },
          lualine_c = {
            { "filename", color = { fg = "#ECEFF4", bg = "none" } },
          },
          lualine_x = {
            { "diagnostics", color = { fg = "#D08770", bg = "none" } },
          },
          lualine_y = {
            { "filetype", color = { fg = "#A3BE8C", bg = "none" } },
          },
          lualine_z = {
            { "location", color = { fg = "#EBCB8B", bg = "none" } },
          },
        },
        inactive_sections = {
          lualine_c = {
            { "filename", color = { fg = "#7A7E8A", bg = "none" } },
          },
        },
      })
      vim.api.nvim_set_hl(0, "StatusLine", { bg = "#3b4252" })
    end,
  },
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts = {
      options = {
        "buffers",
        "curdir",
        "tabpages",
        "winsize",
      },
    },
  },
  {
    "kevinhwang91/nvim-ufo",
    dependencies = { "kevinhwang91/promise-async" },
    opts = {
      provider_selector = function(_, ft, _)
        if ft == "python" then
          return { "indent", "treesitter" }
        else
          return { "treesitter", "indent" }
        end
      end
    },
  },

  {
    "ray-x/go.nvim",
    dependencies = {
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("go").setup({
        goimport = "gopls", -- Use gopls for imports
        gofmt = "gofumpt",  -- Use gofumpt for formatting
        max_line_len = 120,
        test_popup_width = 80,
        test_popup_height = 10,
        lsp_cfg = false, -- Use lspconfig instead
        lsp_gofumpt = true,
        lsp_on_attach = true,
        lsp_keymaps = false, -- We set keymaps in lsp.lua
        lsp_codelens = true,
        lsp_diag_hdlr = true,
        lsp_diag_virtual_text = { space = 0, prefix = "" },
        lsp_diag_signs = true,
        lsp_diag_update_in_insert = false,
        lsp_document_formatting = true,
        -- Run gofmt + goimport on save
        goimports = "gopls",
        fillstruct = "gopls",
        lsp_inlay_hints = {
          enable = true,
          style = "inlay", -- or "eol"
          only_current_line = false,
          show_variable_name = true,
          parameter_hints_prefix = "← ",
          other_hints_prefix = "→ ",
        },
      })
    end,
    event = { "CmdlineEnter" },
    ft = { "go", "gomod" },
  },

  {
    "olexsmir/gopher.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("gopher").setup({
        commands = {
          go = "go",
          gomodifytags = "gomodifytags",
          gotests = "gotests",
          impl = "impl",
          iferr = "iferr",
        },
      })
    end,
    ft = { "go", "gomod" },
  },
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "leoluz/nvim-dap-go",
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      -- DAP UI setup
      dapui.setup()

      -- Go debug adapter
      require("dap-go").setup()

      -- Keymaps for debugging
      vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
      vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "Continue/Start debugging" })
      vim.keymap.set("n", "<leader>do", dap.step_over, { desc = "Step over" })
      vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "Step into" })
      vim.keymap.set("n", "<leader>du", dap.step_out, { desc = "Step out" })
      vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "Open REPL" })
      vim.keymap.set("n", "<leader>dl", dap.run_last, { desc = "Run last" })
      vim.keymap.set("n", "<leader>dt", dap.terminate, { desc = "Terminate debug" })

      -- Auto open/close DAP UI
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end
    end,
  },
}
