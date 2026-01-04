-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Override diagnostic signs with custom Nerd Font icons (runs after LazyVim sets defaults)
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local signs = {
      Error = "", -- skull for errors
      Warn = "", -- bug icon
      Hint = "", -- lightbulb
      Info = "", -- info circle
    }

    for type, icon in pairs(signs) do
      local hl = "DiagnosticSign" .. type
      vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
    end
  end,
})

-- Ruby LSP auto-start is now handled by adam12/ruby-lsp.nvim plugin
