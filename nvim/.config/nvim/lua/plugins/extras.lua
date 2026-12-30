return {
  -- Mostra os atalhos quando você aperta espaço
  { "folke/which-key.nvim", event = "VeryLazy", opts = {} },
  -- Marca as linhas alteradas no git
  { "lewis6991/gitsigns.nvim", event = { "BufReadPre", "BufNewFile" }, opts = {} },
  -- Fecha parênteses e aspas
  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },
  -- Fecha e renomeia tags HTML
  { "windwp/nvim-ts-autotag", event = { "BufReadPre", "BufNewFile" }, opts = {} },
}
