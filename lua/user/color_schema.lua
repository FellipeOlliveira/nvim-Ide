
  {
    "folke/tokyonight.nvim",
    lazy = false, -- carrega na inicialização
    config = function()
      vim.cmd("colorscheme tokyonight")
      vim.o.background = "dark" -- dark ou light
    end,
  },
}

