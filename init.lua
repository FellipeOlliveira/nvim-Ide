

--Inicializa o Gerenciador de Pluguins(lazy)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)


--Coloca os pluguins
require("user.pluguins")


--Insere o arquivo de atalhos
require("user.keymaps")


--Insere as Preferencias
require("user.options")

--Configura o LSP
require("user.lsp")

