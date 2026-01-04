-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Copy file paths to clipboard
vim.keymap.set("n", "<leader>cr", function()
  local relative_path = vim.fn.expand("%:.")
  vim.fn.setreg("+", relative_path)
  vim.notify("Copied relative path: " .. relative_path)
end, { desc = "Copy relative path" })

vim.keymap.set("n", "<leader>cp", function()
  local absolute_path = vim.fn.expand("%:p")
  vim.fn.setreg("+", absolute_path)
  vim.notify("Copied absolute path: " .. absolute_path)
end, { desc = "Copy absolute path" })

-- Move LSP rename to <leader>cR instead
vim.keymap.set("n", "<leader>cR", vim.lsp.buf.rename, { desc = "Rename (LSP)" })
