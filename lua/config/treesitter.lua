local languages = { "lua", "python", "go", "sql" }

-- Does nothing for parsers that are already installed
require("nvim-treesitter").install(languages)

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitter", {}),
  pattern = languages,
  callback = function(args)
    -- Fails while a parser is still being installed
    if not pcall(vim.treesitter.start, args.buf) then
      return
    end
    local lang = vim.treesitter.language.get_lang(args.match)
    if lang and vim.treesitter.query.get(lang, "indents") then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
