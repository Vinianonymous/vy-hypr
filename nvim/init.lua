-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

local theme_file = vim.fn.stdpath("config") .. "/theme.json"
local function load_colorscheme()
  local ok, json = pcall(vim.fn.readfile, theme_file)
  if ok and json and #json > 0 then
    local decoded = vim.fn.json_decode(table.concat(json, "\n"))
    if decoded and decoded.colorscheme then
      return decoded.colorscheme
    end
  end
  return "habamax" -- fallback
end

vim.defer_fn(function()
  local cs = load_colorscheme()
  pcall(vim.cmd.colorscheme, cs)
end, 10)
