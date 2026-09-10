return {
    'akinsho/toggleterm.nvim', 
    version = "*", 
    opts = {
        -- Mantiene il terminale in modalità fluttuante
        direction = 'float',
    },
    keys = {
        -- Imposta <leader>tt per aprire/chiudere il toggleterm
        { "<leader>tt", "<cmd>ToggleTerm<cr>", desc = "Toggle Terminal" },
    }
}
