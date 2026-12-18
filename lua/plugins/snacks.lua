-- Project root of the current file, falling back to the working directory
local function root()
  return vim.fs.root(0, { ".git", "lua" }) or vim.fn.getcwd()
end

local function explorer_root() Snacks.explorer({ cwd = root() }) end
local function explorer_cwd() Snacks.explorer() end

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false, -- needed so `nvim .` opens the explorer
  opts = {
    explorer = {}, -- same explorer (and default keys) as LazyVim; press ? inside it for help
  },
  keys = {
    { "<leader>e",  explorer_root, desc = "Explorer (root dir)" },
    { "<leader>E",  explorer_cwd,  desc = "Explorer (cwd)" },
    { "<leader>fe", explorer_root, desc = "Explorer (root dir)" },
    { "<leader>fE", explorer_cwd,  desc = "Explorer (cwd)" },
  },
}
