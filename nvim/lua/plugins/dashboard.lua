-- ~/.config/nvim/lua/plugins/dashboard.lua
return {
  "folke/snacks.nvim",
  lazy = false,
  priority = 900,
  opts = {
    dashboard = {
      enabled = true,
      preset = {
        header = [[
   ▄█    █▄       ▄████████  ▄█        ▄█        ▄██████▄  
  ███    ███     ███    ███ ███       ███       ███    ███ 
  ███    ███     ███    █▀  ███       ███       ███    ███ 
 ▄███▄▄▄▄███▄▄  ▄███▄▄▄     ███       ███       ███    ███ 
▀▀███▀▀▀▀███▀  ▀▀███▀▀▀     ███       ███       ███    ███ 
  ███    ███     ███    █▄  ███       ███       ███    ███ 
  ███    ███     ███    ███ ███▌    ▄ ███▌    ▄ ███    ███ 
  ███    █▀      ██████████ █████▄▄██ █████▄▄██  ▀██████▀  
        ]],
        keys = {
          { key = "f", desc = "Buscar arquivo", action = ":Telescope find_files" },
          { key = "g", desc = "Buscar texto", action = ":Telescope live_grep" },
          { key = "r", desc = "Arquivos recentes", action = ":Telescope oldfiles" },
          { key = "n", desc = "Novo arquivo", action = ":ene | startinsert" },
          { key = "b", desc = "Barra lateral", action = ":NvimTreeToggle" },
          {
            key = "c",
            desc = "Configuração",
            action = ":Telescope find_files cwd=~/.config/nvim",
          },
          { key = "l", desc = "Plugins", action = ":Lazy" },
          { key = "q", desc = "Sair", action = ":qa" },
        },
      },
      sections = {
        { section = "header" },
        { section = "keys", gap = 0, padding = 1 },
        { title = "Recentes", section = "recent_files", indent = 2, padding = 1 },
        { section = "startup" },
      },
    },
  },
}
