-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- LOMBOK (java)
-- 1. Recupera in modo sicuro il percorso di lombok da Mason
local mason_registry = require("mason-registry")
local jdtls_package = mason_registry.get_package("jdtls")
local lombok_path = jdtls_package:get_install_path() .. "/lombok.jar"

-- 2. Applica la configurazione nativa usando la nuova API di Neovim
vim.lsp.config("jdtls", {
  cmd = {
    "jdtls",
    -- Inietta lombok nel processo Java nativo di JDTLS
    "--jvm-arg=-javaagent:" .. lombok_path,
  },
  -- Identifica la cartella radice del progetto
  root_dir = vim.fs.root(0, { ".git", "pom.xml", "build.gradle" }),
})

vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").naoslang = {
      install_info = {
        url = "https://github.com/NaosLang/tree-sitter-naoslang",
        -- branch = "main",       -- decommenta solo se il branch di default non si chiama "main" o "master"
        -- generate = true,       -- decommenta se NON hai src/parser.c già committato nel repo
        queries = "queries/",
      },
    }
  end,
})

vim.filetype.add({
  extension = {
    ns = "naoslang",
    naos = "naoslang",
  },
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "naoslang" },
  callback = function()
    vim.treesitter.start()
  end,
})
