local git = require("user.ui.git_utils")


--Leader Key -> Space "<Leader>"
vim.g.mapleader = ";"
vim.g.maplocalleader = ";"


-- Atalhos de Navegação e Edicao

-- Leader + q : Open / Close TreeView
vim.api.nvim_set_keymap("n",'<Leader>q',"NvimTreeToggle<CR>", { noremap = true , silent = true})

-- Leader + w Close  File 
vim.api.nvim_set_keymap("n", "<Leader>s",":q<CR>", { noremap = true , silent = true })


-- Leader + s : Save File 
vim.api.nvim_set_keymap("i",'<Leader>s',"<Esc>:w<CR>", { noremap = true , silent = true})


-- Leader + w : Save and Close File
vim.api.nvim_set_keymap("i",'<Leader>w',"<Esc>:wq<CR>", { noremap = true , silent = true})


-- Leader + j : focar na árvore
vim.api.nvim_set_keymap("n", "<Leader>j", ":NvimTreeFocus<CR>", { noremap = true, silent = true })


-- Leader + h : recarregar árvore
vim.api.nvim_set_keymap("n", "<Leader>h", ":NvimTreeRefresh<CR>", { noremap = true, silent = true })


-- Leader + k : criar novo arquivo dentro da árvore
vim.api.nvim_set_keymap("n", "<Leader>k", ":lua require'nvim-tree.api'.fs.create()<CR>", { noremap = true, silent = true })


-- Leader + l : deletar arquivo selecionado
vim.api.nvim_set_keymap("n", "<Leader>l", ":lua require'nvim-tree.api'.fs.remove()<CR>", { noremap = true, silent = true })


-- Leader + r : renomear arquivo selecionado
vim.api.nvim_set_keymap("n", "<Leader>r", ":lua require'nvim-tree.api'.fs.rename()<CR>", { noremap = true, silent = true })

-- Leader + e : buscar arquivo
vim.api.nvim_set_keymap("n","<Leader>e",":lua require('telescope.builtin').find_files()<CR>",{ noremap = true, silent = true} )

-- Leader + g : Neo Git
vim.api.nvim_set_keymap("n", "<Leader>g", ":Neogit<CR>", { noremap = true, silent = true })

-- Leader + d : buscar texto/nome dentro dos arquivos
--vim.api.nvim_set_keymap("n","<Leader>d",":lua require('telescope.builtin').find_files()<CR>",{ noremap = true, silent = true} )


-- Gitsigns

-- Leader + xc : Stage Changes
vim.keymap.set("n", "<leader>xc", ":Gitsigns stage_hunk<CR>")

-- Leader + xd : Reset Changes
vim.keymap.set("n", "<leader>xd", ":Gitsigns reset_hunk<CR>")

-- Leader + xz : Preview Changes
vim.keymap.set("n", "<leader>xz", ":Gitsigns preview_hunk<CR>")


-- Comandos Git

-- Leader + gi : criar repositório com commit inicial
vim.keymap.set("n", "<leader>gi", git.create_repo, { desc = "Init Git Repo + Initial Commit" })

-- Leader + gb : criar branch (vai pedir nome)
vim.keymap.set("n", "<leader>gb", function()
  local branch = vim.fn.input("Nome da nova branch: ")
  git.create_branch(branch)
end, { desc = "Create branch" })

-- Leader + gc : mudar de branch (vai pedir nome)
vim.keymap.set("n", "<leader>gc", function()
  local branch = vim.fn.input("Mudar para branch: ")
  git.checkout_branch(branch)
end, { desc = "Checkout branch" })
