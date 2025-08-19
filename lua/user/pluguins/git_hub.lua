return {
  -- Git integration
  {
    "tpope/vim-fugitive",       -- comandos Git no Neovim
    lazy = false,
  },
  {
    "lewis6991/gitsigns.nvim",   -- indicadores de mudanças no lado do buffer
    lazy = false,
    config = function()
      require("gitsigns").setup()
    end,
  },
  {
    "pwntester/octo.nvim",      -- integração completa com GitHub (PR, Issues)
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
    },
    lazy = false,
    config = function()
      require("octo").setup()
    end,
  },
}

