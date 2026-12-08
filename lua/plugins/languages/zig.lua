return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        zls = {
          settings = {
            zls = {
              enable_import_embedfile_argument_completions = true,
              enable_snippets = true,
              enable_ast_check_diagnostics = true,
              warn_style = true,
              enable_semantic_tokens = true,
            },
          },
        },
      },
    },
  },
}
