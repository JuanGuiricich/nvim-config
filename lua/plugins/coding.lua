return {
  -- Better syntax highlighting (LazyVim includes this but let's ensure Ruby support)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "ruby",
        "javascript",
        "html",
        "css",
        "sql",
        "yaml",
        "json",
        "markdown",
      },
    },
  },

  -- File explorer (neo-tree is already in LazyVim)
  -- Fuzzy finder (telescope is already in LazyVim)

  -- Additional useful plugins
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },
}
