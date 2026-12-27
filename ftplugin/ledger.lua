vim.bo.commentstring = "; %s"

-- hledger-lsp indents postings by 4
vim.bo.tabstop = 4
vim.bo.softtabstop = 4
vim.bo.shiftwidth = 4

-- Complete from the language server while typing. <C-n>/<C-p> select, <C-y> accepts.
vim.bo.complete = "o"
vim.bo.autocomplete = true
vim.bo.completeopt = "menuone,noselect,popup"
