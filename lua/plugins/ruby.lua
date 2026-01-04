return {
  "vim-ruby/vim-ruby",
  ft = { "ruby", "eruby" },
  config = function()
    vim.g.ruby_indent_assignment_style = "variable"
    vim.g.ruby_indent_block_style = "do"
  end,
}
