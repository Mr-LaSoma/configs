return {
  {
    "mrcjkb/rustaceanvim",
    opts = function(_, opts)
      opts.server = opts.server or {}
      opts.server.settings = opts.server.settings or {}
      local ra = opts.server.settings["rust-analyzer"] or {}
      opts.server.settings["rust-analyzer"] = ra

      -- Inlay hints disattivati
      ra.inlayHints = ra.inlayHints or {}
      ra.inlayHints.enable = false

      -- rustfmt: fn_single_line anche su toolchain stabile
      ra.rustfmt = ra.rustfmt or {}
      ra.rustfmt.overrideCommand = { "rustfmt", "--config", "fn_single_line=true" }

      return opts
    end,
  },
}
