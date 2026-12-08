return {
  "stevearc/oil.nvim",
  lazy = false,
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("oil").setup({
      default_file_explorer = true,
      winbar = "%{v:lua.require('oil').get_current_dir()}", -- Mostra percorso in alto

      -- 1. ATTIVA LA VISUALIZZAZIONE DEI FILE NASCOSTI (DOTFILES)
      view_options = {
        show_hidden = true,
      },

      -- 2. CONFIGURAZIONE DEL FLOATING MENU ADATTATO A KANAGAWA
      float = {
        padding = 1, -- Spazio dai bordi dello schermo
        max_width = 120, -- Larghezza massima della finestra
        max_height = 35, -- Altezza massima della finestra
        border = "rounded", -- Bordo arrotondato elegante

        -- Sincronizza i colori della finestra e del bordo con Kanagawa
        win_options = {
          winhl = "Normal:NormalFloat,FloatBorder:FloatBorder",
        },
      },

      keymaps = {
        ["g?"] = "actions.show_help", -- Mostra la guida completa
        ["<CR>"] = "actions.select", -- Invio: apre il file o cartella
        ["<C-v>"] = "actions.select_vsplit", -- Apre in split verticale
        ["<C-h>"] = "actions.select_split", -- Apre in split orizzontale
        ["-"] = "actions.parent", -- Torna alla cartella superiore
        ["_"] = "actions.open_cwd", -- Vai alla cartella di lavoro principale
        ["g."] = "actions.toggle_hidden", -- All'occorrenza nasconde/mostra i file nascosti
      },
    })

    vim.api.nvim_create_user_command("Ex", function()
      vim.cmd("Oil --float")
    end, { force = true, desc = "Apri Oil in float" })
  end,
}
