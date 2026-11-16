-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--

vim.filetype.add({
  pattern = {
    -- Matches any filename containing multiple dots that ends in .yaml or .yml
    [".*%.[^/]+%.yaml"] = "yaml",
    [".*%.[^/]+%.yml"] = "yaml",
  },
})
