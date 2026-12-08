return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        table.insert(opts.ensure_installed, "odin")
      end
    end,
  },

  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      table.insert(opts.ensure_installed, "ols")
    end,
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ols = {
          -- Mantieni qui le tue impostazioni personalizzate di OLS
          settings = {
            enable_hover = true,
            enable_snippets = true,
            enable_inlay_hints_params = true,
            enable_inlay_hints_default_params = true,
          },
        },
      },
      -- Questo blocco dice a LazyVim cosa fare quando configura OLS
      setup = {
        ols = function(_, opts)
          LazyVim.lsp.on_attach(function(client, bufnr)
            if client.name == "ols" then
              -- Disabilita la formattazione nativa dell'LSP al volo
              client.server_capabilities.documentFormattingProvider = false
              client.server_capabilities.documentRangeFormattingProvider = false
            end
          end)
        end,
      },
    },
  },
}
