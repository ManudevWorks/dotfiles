-- lua/plugins/git.lua
return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  cmd = "Neotree",
  keys = {
    { "<leader>gg", "<cmd>Neotree git_status right toggle<cr>", desc = "Git: barra lateral" },
  },
  opts = {
    window = { width = 40 },
  },
}
