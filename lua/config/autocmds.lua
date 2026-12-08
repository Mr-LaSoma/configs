-- Helper: disabilita autoformat per filetype
local disable_autoformat = function(patterns)
  vim.api.nvim_create_autocmd("FileType", {
    pattern = patterns,
    callback = function()
      vim.b.autoformat = false
    end,
  })
end

disable_autoformat({ "javascript", "javascriptreact" })
disable_autoformat({ "c", "cpp" })

-- C / C++: niente indent automatico (gestito manualmente)
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp" },
  callback = function()
    vim.opt_local.cindent = false
    vim.opt_local.smartindent = false
  end,
})

-- LLVM: filetype detection
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = { "*.ll" },
  callback = function()
    vim.bo.filetype = "llvm"
  end,
})

-- NAOS: filetype detection + treesitter
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = { "*.ns" },
  callback = function()
    vim.bo.filetype = "naos"
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "naos",
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
