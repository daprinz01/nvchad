require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
--
local opts = { noremap = true, silent = true }

-- ===============================
-- FUNCTIONS / SYMBOLS NAVIGATION
-- ===============================

-- 1. List functions (symbols) in the current buffer
map("n", "<leader>sf", function()
  require("telescope.builtin").lsp_document_symbols()
end, opts)

-- 2. List all workspace symbols
map("n", "<leader>ss", function()
  require("telescope.builtin").lsp_dynamic_workspace_symbols()
end, opts)

-- 3. Toggle a sidebar outline using symbols-outline.nvim
map("n", "<leader>so", function()
  -- load only if plugin installed
  if pcall(require, "symbols-outline") then
    require("symbols-outline").toggle_outline()
  else
    vim.notify("symbols-outline.nvim not installed", vim.log.levels.WARN)
  end
end, opts)
