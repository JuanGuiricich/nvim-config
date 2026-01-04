return {
  -- Ruby LSP plugin - handles setup and auto-start
  {
    "adam12/ruby-lsp.nvim",
    ft = "ruby",
    opts = {
      capabilities = {
        general = {
          positionEncodings = { "utf-8", "utf-16" }, -- Fix encoding conflict with Copilot
        },
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    -- Disable LazyVim's default <leader>cr keymap
    keys = {
      { "<leader>cr", false },
    },
  },
}
