local obj_ = {}

-- cria repositório, adiciona todos os arquivos e faz commit inicial
function obj_.create_repo()
  vim.fn.system("git init")
  vim.fn.system("git add .")
  vim.fn.system('git commit -m "Initial commit 🚀"')
  print("Repositório inicializado e commit criado ✅")
end

-- cria uma branch nova
function obj_.create_branch(branch_name)
  if branch_name == nil or branch_name == "" then
    print("⚠️  Você precisa informar o nome da branch")
    return
  end
  vim.fn.system("git checkout -b " .. branch_name)
  print("Branch criada e alterada para: " .. branch_name)
end

-- muda para uma branch existente
function obj_.checkout_branch(branch_name)
  if branch_name == nil or branch_name == "" then
    print("⚠️  Você precisa informar o nome da branch")
    return
  end
  vim.fn.system("git checkout " .. branch_name)
  print("Mudou para branch: " .. branch_name)
end

return obj_

