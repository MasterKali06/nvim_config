return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/nvim-cmp",
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-cmdline",
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
  },
  config = function()
    -- Setup Mason
    require("mason").setup()
    require("mason-lspconfig").setup({
      automatic_installation = true,
    })

    -- Setup autocompletion
    local cmp = require('cmp')
    local luasnip = require('luasnip')

    cmp.setup({
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      mapping = cmp.mapping.preset.insert({
        ['<C-b>'] = cmp.mapping.scroll_docs(-4),
        ['<C-f>'] = cmp.mapping.scroll_docs(4),
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<C-e>'] = cmp.mapping.abort(),
        ['<CR>'] = cmp.mapping.confirm({ select = true }),
        ['<Tab>'] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          elseif luasnip.expand_or_jumpable() then
            luasnip.expand_or_jump()
          else
            fallback()
          end
        end, { 'i', 's' }),
        ['<S-Tab>'] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_prev_item()
          elseif luasnip.jumpable(-1) then
            luasnip.jump(-1)
          else
            fallback()
          end
        end, { 'i', 's' }),
      }),
      sources = cmp.config.sources({
        { name = 'nvim_lsp' },
        { name = 'luasnip' },
      }, {
        { name = 'buffer' },
      })
    })

    -- Enable LSPs (using vim.lsp.enable as in your original)
    vim.lsp.enable({
      "ts_ls",
      "lua_ls",
      "pyright",
      "gopls" -- Added Go
    })

    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    -- Go LSP configuration (using vim.lsp.config as in your original)
    vim.lsp.config('gopls', {
      capabilities = capabilities,
      settings = {
        gopls = {
          analyses = {
            unusedparams = true,
          },
          staticcheck = true,
          gofumpt = true,
        },
      },
      on_attach = function(client, bufnr)
        local opts = { buffer = bufnr, remap = false }

        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>fmt", function()
          vim.lsp.buf.format({ async = true })
        end, opts)
      end,
    })

    vim.lsp.config('ts_ls', {
      capabilities = capabilities,
      filetypes = {
        "javascript",
        "javascriptreact",
        "javascript.jsx",
        "typescript",
        "typescriptreact",
        "typescript.tsx"
      },
    })

    vim.lsp.config('pyright', {
      capabilities = capabilities
    })

    vim.lsp.config('lua_ls', {
      capabilities = capabilities
    })

    --------------------------------------------------
    -- Hover & signature UI (THIS IS THE IMPORTANT PART)
    --------------------------------------------------

    -- Hover (Shift+K)
    vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(
      vim.lsp.handlers.hover,
      {
        border = "rounded",
        max_width = 80,
        max_height = 20,
      }
    )

    -- Signature help (while typing)
    vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(
      vim.lsp.handlers.signature_help,
      {
        border = "rounded",
      }
    )

    --------------------------------------------------
    -- Float styling (padding + contrast)
    --------------------------------------------------
    vim.api.nvim_set_hl(0, "NormalFloat", {
      bg = "#2E3440", -- nordic dark
    })

    vim.api.nvim_set_hl(0, "FloatBorder", {
      fg = "#88C0D0", -- nordic blue
      bg = "#2E3440",
    })

    vim.api.nvim_set_hl(0, "FloatTitle", {
      fg = "#A3BE8C",
      bg = "#2E3440",
      bold = true,
    })
  end
}
