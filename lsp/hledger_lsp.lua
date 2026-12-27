-- hledger-lsp: https://github.com/juev/hledger-lsp
-- Uses the binary from $PATH if there is one, otherwise the copy that the
-- VS Code extension (evsyukov.hledger) downloads and keeps up to date.
local vscode_bin = vim.fn.expand("~/Library/Application Support/Code/User/globalStorage")
  .. "/evsyukov.hledger/hledger-lsp"

return {
  cmd = { vim.fn.executable("hledger-lsp") == 1 and "hledger-lsp" or vscode_bin },
  filetypes = { "ledger" },
  root_markers = { "hledger.conf", ".hledger.conf", ".git" },
  -- Neovim calls the filetype "ledger", the server expects "hledger"
  get_language_id = function() return "hledger" end,
}
