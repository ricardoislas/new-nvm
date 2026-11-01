return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            auto_close = true, -- close explorer when file is open
            layout = {
              preview = true,
              layout = {
                box = "horizontal",
                width = 0.8,
                min_width = 120,
                height = 0.99,
                {
                  box = "vertical",
                  width = 0.4,
                  border = "rounded",
                  title = "{title} {live} {flags}",
                  { win = "input", height = 1, border = "bottom" },
                  { win = "list", border = "none" },
                },
                {
                  win = "preview",
                  title = "{preview}",
                  border = "rounded",
                },
              },
            },
          },
        },
      },
    },
    keys = {
      -- stylua: ignore start 
      { "<leader>e", function() Snacks.explorer() end, desc = "File Explorer", },
      { "<leader>E", function() Snacks.explorer({ cwd = LazyVim.root() }) end, desc = "File Explorer", },
      -- stylua: ignore end
    },
  },
}
