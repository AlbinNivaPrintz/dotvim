local configs = require("nvim-treesitter.configs")

configs.setup({
  ensure_installed = {"lua", "python", "go"},
  highlight = { enable = true},
  indent = { enable = true},
})
