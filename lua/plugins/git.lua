return {
  -- Git signs in gutter (already included in LazyVim but ensuring config)
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = {
        delay = 300,
      },
    },
  },

  -- Git fugitive for git commands
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "Gdiff", "Gread", "Gwrite", "Ggrep", "GMove", "GDelete", "GBrowse", "GRemove" },
  },
}
