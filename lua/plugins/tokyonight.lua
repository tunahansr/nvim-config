return {
  {
    "svrana/neosolarized.nvim",
    dependencies = { "tjdevries/colorbuddy.nvim" },
    lazy = false,
    priority = 1000,
    config = function()
      vim.o.background = "dark"

      require("neosolarized").setup({
        comment_italics = true,
        background_set = false,
      })

      vim.cmd.colorscheme("neosolarized")
    end,
  },

  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    priority = 900,
    config = function()
      require("transparent").setup({
        extra_groups = {
          "NormalFloat",
          "NeoTreeNormal",
          "NeoTreeNormalNC",
          "NvimTreeNormal",
          "NvimTreeNormalNC",
        },
      })

      vim.cmd("TransparentEnable")
    end,
  },
}
