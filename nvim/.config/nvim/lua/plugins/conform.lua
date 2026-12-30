-- lua/plugins/conform.lua
local web = { "prettierd", "prettier", stop_after_first = true }

return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = true })
      end,
      mode = { "n", "x" },
      desc = "Formatar arquivo ou seleção",
    },
  },
  opts = {
    formatters_by_ft = {
      javascript = web,
      javascriptreact = web,
      typescript = web,
      typescriptreact = web,
      json = web,
      jsonc = web,
      html = web,
      css = web,
      scss = web,
      yaml = web,
      markdown = web,
      vue = web,
      lua = { "stylua" },
      liquid = web,
    },

    default_format_opts = { lsp_format = "fallback" },
    format_on_save = { timeout_ms = 2000 },
  },
}
