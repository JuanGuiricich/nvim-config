return {
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  event = "VeryLazy",
  config = true,
  keys = {
    { "<leader>st", "<cmd>TodoTelescope<cr>", desc = "Find TODOs" },
  },
}
