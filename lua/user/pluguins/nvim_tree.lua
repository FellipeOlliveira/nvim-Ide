return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      -- Carrega os devicons
      require("nvim-web-devicons").setup({
        default = true, -- mostra ícone padrão se não tiver ícone específico
      })

      -- Configura o NvimTree
      require("nvim-tree").setup({
        sort_by = "name",
        view = { width = 25, side = "left", preserve_window_proportions = true },
        renderer = {
          group_empty = true,
          icons = {
            show = {
              file = true,
              folder = true,
              folder_arrow = true,
              git = true,
            },
          },
        },
        update_focused_file = { enable = true },
      })
    end,
  },
}

