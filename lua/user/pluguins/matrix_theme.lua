return {
  {
    "folke/matrix.nvim",
    lazy = false,
    config = function()
      vim.cmd("colorscheme matrix")
      vim.o.background = "dark"
    end,
  },
}

