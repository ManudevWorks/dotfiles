-- ~/.config/nvim/lua/plugins/lsp.lua
return {
  "mason-org/mason-lspconfig.nvim",
  lazy = false,
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "neovim/nvim-lspconfig",
    {
      "saghen/blink.cmp",
      version = "1.*",
      opts = { keymap = { preset = "enter" } }, -- Enter aceita a sugestão
    },
  },
  config = function()
    -- Faz o servidor de Lua reconhecer o "vim" da sua config
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
        },
      },
    })

    -- Instala e ativa os servidores
    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        "ts_ls",
        "html",
        "cssls",
        "jsonls",
        "shopify_theme_ls",
        "eslint",
      },
    })

    -- Mostra a mensagem de erro no fim da linha
    vim.diagnostic.config({ virtual_text = true, severity_sort = true })

    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(ev)
        local function map(tecla, acao, desc)
          vim.keymap.set("n", tecla, acao, { buffer = ev.buf, desc = desc })
        end
        map("gd", vim.lsp.buf.definition, "Ir para definição")
        map("<leader>cr", vim.lsp.buf.rename, "Renomear")
        map("<leader>ca", vim.lsp.buf.code_action, "Ações de código")
        map("<leader>cd", vim.diagnostic.open_float, "Ver erro da linha")
      end,
    })
  end,
}
