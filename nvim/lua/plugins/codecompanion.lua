return {
  "olimorris/codecompanion.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "zbirenbaum/copilot.lua", -- Integrates cleanly with your working copilot auth
  },
  config = function()
    require("codecompanion").setup({
      strategies = {
        chat = { adapter = "copilot" },
        inline = { adapter = "copilot" },
      },
    })
  end,
}
