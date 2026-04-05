-----------------------------------------------------------
-- Basic options
-----------------------------------------------------------
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"

vim.g.mapleader = " "

-- RTL / Arabic
vim.opt.arabicshape = true
vim.opt.termbidi = true

-----------------------------------------------------------
-- Folding
-----------------------------------------------------------
vim.opt.foldenable = true
vim.opt.foldmethod = "manual"
vim.opt.foldlevelstart = 99
vim.opt.viewoptions = { "cursor", "folds" }
vim.keymap.set("n", "zM", function()
  require("ufo").closeAllFolds()
end)

vim.keymap.set("n", "zR", function()
  require("ufo").openAllFolds()
end)
vim.keymap.set("n", "zc", "zc") -- manual fold still works
vim.keymap.set("n", "zo", "zo")


-----------------------------------------------------------
-- Keymaps
-----------------------------------------------------------

-- NvimTree
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file tree" })

-- Terminals
-- Horizontal terminal
vim.keymap.set("n", "<leader>y", function()
  require("toggleterm").toggle(1, 10, nil, "horizontal")
end, { desc = "Horizontal terminal" })

-- Vertical terminal
vim.keymap.set("n", "<leader>t", function()
  require("toggleterm").toggle(2, 50, nil, "vertical")
end, { desc = "Vertical terminal" })
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

-- Window navigation
vim.keymap.set("n", "<C-Left>", "<C-w>h")
vim.keymap.set("n", "<C-Right>", "<C-w>l")
vim.keymap.set("n", "<C-Down>", "<C-w>j")
vim.keymap.set("n", "<C-Up>", "<C-w>k")

-- Telescope
vim.keymap.set("n", "<leader>ff", ":Telescope find_files<CR>")
vim.keymap.set("n", "<leader>fg", ":Telescope live_grep<CR>")

-- Bufferline
vim.keymap.set("n", "<A-Right>", "<Cmd>BufferLineCycleNext<CR>")
vim.keymap.set("n", "<A-Left>", "<Cmd>BufferLineCyclePrev<CR>")
vim.keymap.set("n", "<A-c>", function()
  local bufs = vim.fn.getbufinfo({ buflisted = 1 })
  if #bufs > 1 then
    vim.cmd("bp | bd #")
  else
    vim.cmd("bd")
    vim.cmd("NvimTreeFocus")
  end
end)

-- LSP
vim.keymap.set("n", "<leader>gt", vim.lsp.buf.definition)
vim.keymap.set("n", "K", vim.lsp.buf.hover)

-- Move lines
vim.keymap.set("n", "<A-Down>", "<Cmd>m .+1<CR>")
vim.keymap.set("n", "<A-Up>", "<Cmd>m .-2<CR>")
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv")

-----------------------------------------------------------
-- AUTOCMDS
-----------------------------------------------------------

-- Save view (folds, cursor) when leaving a window
vim.api.nvim_create_autocmd("BufWinLeave", {
  callback = function()
    if vim.bo.buftype == "" then
      vim.cmd("silent! mkview")
    end
  end,
})


vim.api.nvim_create_autocmd("BufReadPost", {
  once = true,
  callback = function()
    if vim.bo.buftype == "" then
      vim.cmd("silent! loadview")
    end
  end,
})



-- Prevent NvimTree from appearing as a buffer
vim.api.nvim_create_autocmd("FileType", {
  pattern = "NvimTree",
  callback = function()
    vim.opt_local.buflisted = false
  end,
})

-----------------------------------------------------------
-- Persistence.nvim integration
-----------------------------------------------------------

vim.keymap.set("n", "<leader>qs", function()
  require("persistence").load()
end, { desc = "Restore session" })

vim.keymap.set("n", "<leader>ql", function()
  require("persistence").load({ last = true })
end, { desc = "Restore last session" })

vim.keymap.set("n", "<leader>qw", function()
  require("persistence").save()
end, { desc = "Save session" })

vim.keymap.set("n", "<leader>qd", function()
  require("persistence").stop()
end, { desc = "Stop session tracking" })

-- Close tree before saving session
vim.api.nvim_create_autocmd("User", {
  pattern = "PersistenceSavePre",
  callback = function()
    if package.loaded["nvim-tree"] then
      require("nvim-tree.api").tree.close()
    end
  end,
})

-- Reopen tree after loading session
vim.api.nvim_create_autocmd("User", {
  pattern = "PersistenceLoadPost",
  callback = function()
    if package.loaded["nvim-tree"] then
      require("nvim-tree.api").tree.open()
    end
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.bo[buf].buftype == "terminal" then
        vim.api.nvim_buf_delete(buf, { force = true })
      end
    end
  end,
})
