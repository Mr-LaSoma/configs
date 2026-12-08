-- Parser treesitter personalizzati (LLVM, NAOS).
-- Supporta sia la vecchia API (master) che la nuova (main branch).

local ok_ts, ts_parsers = pcall(require, "nvim-treesitter.parsers")
if not ok_ts or not ts_parsers then
  return
end

local function get_parser_configs()
  if type(ts_parsers.get_parser_configs) == "function" then
    return ts_parsers.get_parser_configs()
  end
  return ts_parsers
end

local configs = get_parser_configs()

-- LLVM
configs.llvm = {
  install_info = {
    url = "https://github.com/benwilliamgraham/tree-sitter-llvm",
    files = { "src/parser.c" },
    branch = "main",
  },
  filetype = "llvm",
}

-- NAOS (parser locale)
configs.naos = {
  install_info = {
    url = vim.fn.expand("~/userFiles/programming/naos-scuola/compiler/tree-sitter"),
    files = { "src/parser.c" },
    branch = "main",
  },
  filetype = "naos",
}
