return {
  "vyfor/cord.nvim",
  build = ":Cord update",
  lazy = false,
  opts = {
    user_stub = false,

    variables = {
      file_dir = function()
        local path = vim.api.nvim_buf_get_name(0)
        if path == "" then
          return "No File"
        end
        return vim.fs.basename(vim.fs.dirname(path))
      end,
    },

    display = {
      theme = "default",
      show_cursor_line = true,
      show_repository = true,
      swap_fields = false,
    },

    text = {
      -- Opzioni esistenti e personalizzate
      viewing = "Viewing ${filename} in ${file_dir}",
      editing = "Editing ${filename} [${file_dir}]",
      file_browser = "Browsing files in ${tooltip}",
      plugin_manager = "Managing plugins",
      workspace = "Workspace: ${workspace}",

      -- Nuove opzioni aggiunte
      default = "Coding in Neovim",
      lsp = "Configuring LSP in ${name}",
      docs = "Reading ${name}",
      vcs = "Committing changes in ${name}",
      notes = "Taking notes in ${name}",
      debug = "Debugging in ${name}",
      test = "Testing in ${name}",
      diagnostics = "Fixing problems in ${name}",
      games = "Playing ${name}",
      terminal = "Running commands in ${name}",
      dashboard = "Home",
    },

    idle = {
      enable = true,
      timeout = 300000,
      text = "Idle",
      tooltip = "Away from keyboard",
    },
  },
}
