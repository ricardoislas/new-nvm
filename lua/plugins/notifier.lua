return {
  "snacks.nvim",
  opts = {
    notifier = {
      timeout = 3000, -- default timeout in ms
      width = { min = 40, max = 0.99 },
      height = { min = 1, max = 0.6 },
      -- editor margin to keep free. tabline and statusline are taken into account automatically
      margin = { top = 0, right = 0, bottom = 0 },
      padding = true, -- add 1 cell of left/right padding to the notification window
      gap = 0, -- gap between notifications
    },
  },
}
