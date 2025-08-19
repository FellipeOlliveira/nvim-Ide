local status, lspconfig = pcall(require, "lspconfig")
if not status then
  vim.notify("nvim-lspconfig não está instalado!", vim.log.levels.ERROR)
  return
end


--LUA
lspconfig.lua_ls.setup({
  settings = {
    Lua = {
	      diagnostics = { globals = { "vim" } }, -- evita erros para global vim
      workspace = { library = vim.api.nvim_get_runtime_file("", true) },
    },
  },
})

-- Python
lspconfig.pyright.setup{}


-- JS / TypeScript
lspconfig.ts_ls.setup{}

-- HTML
lspconfig.html.setup{}

-- CSS
lspconfig.cssls.setup{}

