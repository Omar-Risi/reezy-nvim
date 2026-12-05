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



vim.g.loaded_netrwPlugin = nil
vim.g.netrw_banner = 0    -- hide the help banner (toggle it with I)
vim.g.netrw_liststyle = 3 -- tree view
vim.g.netrw_winsize = 25  -- sidebar width in %
vim.g.netrw_browse_split = 4
vim.g.netrw_altv = 1
vim.g.netrw_keepdir = 0                          -- keep the working directory in sync with the browser
vim.g.netrw_list_hide = [[\(^\|\s\s\)\zs\.\S\+]] -- hide dotfiles; toggle with gh



vim.api.nvim_create_autocmd("FileType", {
  pattern = "netrw",
  callback = function(ev)
    vim.bo[ev.buf].bufhidden = "wipe" -- delete the tree buffer when its window closes
    local o = { buffer = ev.buf, remap = true, silent = true }

    -- l: expand dir, or open file and close the sidebar
    vim.keymap.set("n", "l", function()
      local explorer = vim.api.nvim_get_current_win()
      vim.cmd([[exe "normal \<CR>"]])
      local cur = vim.api.nvim_get_current_win()
      if cur ~= explorer and vim.api.nvim_win_is_valid(explorer) then
        pcall(vim.api.nvim_win_close, explorer, true)
      end
    end, o)

    -- override netrw's <C-l> (refresh) so it moves to the code window
    vim.keymap.set("n", "<C-l>", "<C-w>l", { buffer = ev.buf, silent = true })

    vim.keymap.set("n", "h", "-", o)
    vim.keymap.set("n", "a", "%", o)
    vim.keymap.set("n", "A", "d", o)
    vim.keymap.set("n", "r", "R", o)
    vim.keymap.set("n", "<Esc>", "<cmd>Lexplore<cr>", o)
  end,
}) -- don't let netrw hijack `nvim .` / `:e dir`; Lexplore still works

vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    pcall(vim.api.nvim_del_augroup_by_name, "FileExplorer")
  end,
})
