return {
  "duxlabs-dev/base46",
  lazy = false,
  priority = 1000,
  config = function()
    require("base46").setup({})
    vim.cmd.colorscheme("dms")
  end,
}
