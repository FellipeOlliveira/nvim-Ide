-- Mostrar números das linhas
vim.opt.number = true          -- números absolutos
vim.opt.relativenumber = false -- true para relativos

-- Mostrar linha e coluna do cursor
vim.opt.ruler = true

-- Destacar a linha atual
vim.opt.cursorline = true

-- Espaçamento de tabs
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true


-- Cores e Estilização
vim.cmd("hi Normal guibg=#000000 guifg=#66CDAA")
vim.cmd("hi Comment guifg=#9370DB gui=italic")
vim.cmd("hi LineNr guifg=#66CDAA")
vim.cmd("hi CursorLineNr guifg=#7FFFD4 gui=bold")
vim.cmd("hi CursorLine guibg=#001414")
vim.cmd("hi String guifg=#87CEFA")
vim.cmd("hi Function guifg=#BA55D3 gui=bold")
vim.cmd("hi Keyword guifg=#8A2BE2 gui=bold")
vim.cmd("hi Identifier guifg=#66CDAA")
vim.opt.cursorline = true
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.background = "dark"
