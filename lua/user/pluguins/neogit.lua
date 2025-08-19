return {
  {
    "TimUntersberger/neogit",
    dependencies = "nvim-lua/plenary.nvim",
    config = function()
      require("neogit").setup({
        -- Opções básicas
        integrations = {
          telescope = true,  -- integração com telescope
        },
      })
    end,
  },
}

