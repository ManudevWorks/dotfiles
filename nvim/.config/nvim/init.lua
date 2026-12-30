vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true -- espaços no lugar de tabs
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.ignorecase = true -- busca ignora maiúsculas...
vim.opt.smartcase = true -- ...a menos que você digite uma
vim.opt.undofile = true -- desfazer funciona mesmo depois de fechar
vim.opt.signcolumn = "yes" -- a tela não pula quando surge um erro
vim.opt.scrolloff = 8
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.clipboard = "unnamedplus" -- copia e cola com o sistema

require("config.lazy")
