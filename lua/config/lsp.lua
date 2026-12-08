-- Configurazioni LSP che usano la nuova API vim.lsp.config (Nvim 0.11+)

-- ═══════════════════════════════════════════════════════════
-- JAVA / LOMBOK
-- ═══════════════════════════════════════════════════════════
-- Mason deve essere già caricato → aspettiamo l'evento User VeryLazy
-- (VeryLazy è un User event di lazy.nvim, NON un evento nativo).
local function setup_java_lombok()
  local ok, mason_registry = pcall(require, "mason-registry")
  if not ok then
    return
  end

  -- jdtls potrebbe non essere ancora installato (primo avvio): non crashare.
  local ok_pkg, jdtls_package = pcall(mason_registry.get_package, "jdtls")
  if not ok_pkg or not jdtls_package then
    return
  end

  local install_path = jdtls_package:get_install_path()
  if not install_path then
    return
  end

  local lombok_path = install_path .. "/lombok.jar"

  vim.lsp.config("jdtls", {
    cmd = {
      "jdtls",
      "--jvm-arg=-javaagent:" .. lombok_path,
    },
    root_dir = function(bufnr)
      return vim.fs.root(bufnr, { ".git", "pom.xml", "build.gradle" })
    end,
  })
end

vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  once = true,
  callback = setup_java_lombok,
})

-- ═══════════════════════════════════════════════════════════
-- GODOT / GDSCRIPT
-- ═══════════════════════════════════════════════════════════
local port = os.getenv("GDScript_Port") or "6005"

vim.lsp.config("gdscript", {
  cmd = vim.lsp.rpc.connect("127.0.0.1", tonumber(port)),
  filetypes = { "gd", "gdscript", "gdscript3" },
  root_markers = { "project.godot", ".git" },
})
vim.lsp.enable("gdscript")
