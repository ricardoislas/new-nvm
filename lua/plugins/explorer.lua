-- width of the explorer's tree panel, adapted to its content
local MIN_W, MAX_W, PAD = 30, 50, 2
local tree_width = MIN_W

-- widest rendered line in the explorer list (icons, indent, git status...)
local function measure(picker)
  local widest = 0
  for i = 1, picker.list:count() do
    local item = picker.list:get(i)
    if item then
      local w = 0
      for _, chunk in ipairs(picker.format(item, picker)) do
        if type(chunk[1]) == "string" then
          w = w + vim.api.nvim_strwidth(chunk[1])
        end
      end
      widest = math.max(widest, w)
    end
  end
  return math.min(MAX_W, math.max(MIN_W, widest + PAD))
end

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
                height = 0.99,
                {
                  box = "vertical",
                  -- See events hooks at the bottom (after layout)
                  -- to understand how tree_width is updated
                  width = function()
                    return tree_width
                  end,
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
            -- fires when the list/cursor changes (also after expand/collapse,
            -- since the finder recreates the items)
            on_change = function(picker)
              local w = measure(picker)
              if w ~= tree_width then
                tree_width = w
                vim.schedule(function()
                  if not picker.closed then
                    picker.layout:update()
                  end
                end)
              end
            end,
            on_close = function()
              tree_width = MIN_W
            end,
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
