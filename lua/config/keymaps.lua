-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set
map("i", "jk", "<ESC>")
map("n", "<leader>l", "<cmd>noh<cr>", { desc = "Clears highlights" })
map("n", "<leader>td", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { silent = true, noremap = true, desc = "Toggle diagnostic" })
map("n", "<leader>R", "<cmd>source $MYVIMRC | echo 'Reloaded configuration!'<cr>", { desc = "Reload Neovim Config" })
map("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
