-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Remap formatting for better ergonomics -------------------------------------
vim.keymap.set("n", "<leader>cv", function()
  LazyVim.format({ force = true }) -- Same as LazyVim's manual formatting
end, { desc = "Format" })

-- Add an extra way to toggle lsp inline hints
vim.keymap.set("n", "<leader>ch", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle inline hints (LSP)" })
