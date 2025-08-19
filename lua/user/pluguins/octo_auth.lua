return {
  {
    "pwntester/octo.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
    },
    lazy = false,
    config = function()
      require("octo").setup({
        github_hostname = "github.com",
        auth = {
          token = os.getenv("NVIM_GIT_HUB_TOKEN"),
        },
      })
    end,
  },
}

