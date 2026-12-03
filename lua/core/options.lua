local o = vim.opt

o.number = true
o.relativenumber = true
o.termguicolors = true
o.signcolumn = "yes"
o.cursorline = true
o.scrolloff = 8
o.wrap = false

o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.smartindent = true

o.ignorecase = true
o.smartcase = true
o.splitright = true
o.splitbelow = true
o.undofile = true
o.updatetime = 300 -- COC likes this lower
o.clipboard = "unnamedplus"



vim.g.netrw_banner = 0                           -- hide the help banner (toggle it with I)
vim.g.netrw_liststyle = 3                        -- tree view
vim.g.netrw_winsize = 25                         -- sidebar width in %
vim.g.netrw_keepdir = 0                          -- keep the working directory in sync with the browser
vim.g.netrw_list_hide = [[\(^\|\s\s\)\zs\.\S\+]] -- hide dotfiles; toggle with gh


vim.api.nvim_create_autocmd("FileType", {
  pattern = "netrw",
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = "no"
    vim.opt_local.winhighlight = "Normal:NormalFloat,EndOfBuffer:NormalFloat"
  end,
})
