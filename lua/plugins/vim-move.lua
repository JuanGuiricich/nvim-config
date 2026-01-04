return {
  "matze/vim-move",
  event = "VeryLazy",
  config = function()
    vim.g.move_key_modifier = 'C'
    vim.g.move_key_modifier_visualmode = 'C'
  end,
}