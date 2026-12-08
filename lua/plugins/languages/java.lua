return {
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      -- Aumenta memoria heap per jdtls (utile con progetti Gradle grandi)
      vim.lsp.config.jdtls.init_options = vim.tbl_deep_extend(
        "force",
        vim.lsp.config.jdtls.init_options or {},
        { settings = { java = { jdt = { ls = { vmargs = "-Xmx2G" } } } } }
      )

      local cmd = opts.cmd or { vim.fn.exepath("jdtls") }
      table.insert(cmd, "-Xmx4G")
      table.insert(cmd, "-Xms1G")
      opts.cmd = cmd

      return opts
    end,
  },
}
