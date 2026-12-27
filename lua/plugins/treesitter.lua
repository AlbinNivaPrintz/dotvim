-- Building parsers needs the tree-sitter CLI: cargo install --locked tree-sitter-cli
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
}
