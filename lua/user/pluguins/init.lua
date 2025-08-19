local lazy = require("lazy")
local plugins = {}

local plugin_files = {
  "user.pluguins.nvim_tree"
  ,"user.pluguins.neogit"
  ,"user.pluguins.octo_auth"
  ,"user.pluguins.mason"
  ,"user.pluguins.lsp_config"
  ,"user.pluguins.completion"
  ,"user.pluguins.telescope"
  ,"user.pluguins.git_hub"
--  ,"user.pluguins.matrix_theme"
--  ,"user.pluguins.colors"
}

for _, file in ipairs(plugin_files) do
  local ok, tbl = pcall(require, file)
  if ok then
    if type(tbl) == "table" then
      for _, p in ipairs(tbl) do
        table.insert(plugins, p)
      end
    else
      print(file .. " não retornou uma tabela!")
    end
  else
    print("Erro ao carregar " .. file)
  end
end

lazy.setup(plugins)


