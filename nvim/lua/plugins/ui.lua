return {
  "nvim-tree/nvim-tree.lua",
  lazy = false,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  keys = {
    { "<leader>b", "<cmd>NvimTreeToggle<cr>", desc = "Open Sidebar" },
  },
  config = function()
    require("nvim-tree").setup({})
  end,
}
