return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end
  },
  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "rust_analyzer" },
      })
    end
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      vim.lsp.enable('lua_ls')
      vim.lsp.enable('rust_analyzer')
      vim.lsp.enable('hledger_lsp')

      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('UserLspConfig', {}),
        callback = function(env)
          vim.bo[env.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

          vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
          vim.keymap.set({'n', 'v'}, '<leader>ca', vim.lsp.buf.code_action, {})
          vim.keymap.set({'n', 'v'}, '<leader>cf', vim.lsp.buf.format, {})

          local client = vim.lsp.get_client_by_id(env.data.client_id)
          if client and client.name == 'hledger_lsp' then
            -- Lets accepted completions expand snippets
            vim.lsp.completion.enable(true, client.id, env.buf)
          end
        end
      })
    end
  },
}
