return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- do not support lazyloading
  build = ":TSUpdate",
  config = function()
    local langs = { "python", "typescript", "liquid", "html", "css", "javascript", "json" }
    require("nvim-treesitter").install(langs)
    vim.api.nvim_create_autocmd("FileType", {
      pattern = langs,
      callback = function()
        vim.treesitter.start()
      end,
    })
  end,
}
