return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<leader>sf", "<cmd>Telescope find_files cws=../<cr>", desc = "Trova File" },
    { "<leader>sh", "<cmd>Telescope help_tags<cr>", desc = "Telescope Help tags" },
    { "<leader>sP", "<cmd>Telescope find_files cwd=~/.config/nvim/<cr>", desc = "Search in nvim config" },
    { "<leader>sg", "<cmd>Telescope live_grep<cr>", desc = "Cerca Testo" },
    { "<leader>sb", "<cmd>Telescope buffers<cr>", desc = "Buffer Aperti" },
  },
}
