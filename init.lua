-- .journal and .ledger are already detected as "ledger"
vim.filetype.add({ extension = { hledger = "ledger" } })

-- Plugin manager
require("config.lazy")

-- Plugin configuration
require("config.telescope")
require("config.treesitter")

-- Set basic tab settings
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")

vim.cmd("colorscheme everforest")

vim.cmd("set relativenumber")
vim.cmd("set number")

vim.keymap.set("i", "jj", "<ESC>", {silent = true})
