local map = vim.keymap.set
local opts = { silent = true }

-- Navigate splits
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- Create / close splits
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Split vertical" })
map("n", "<leader>sh", "<cmd>split<cr>", { desc = "Split horizontal" })
map("n", "<leader>sx", "<cmd>close<cr>", { desc = "Close split" })
map("n", "<leader>so", "<cmd>only<cr>", { desc = "Only this split" })
map("n", "<leader>se", "<C-w>=", { desc = "Equalize splits" })

-- Resize
map("n", "<A-h>", "<cmd>vertical resize -3<cr>", opts)
map("n", "<A-l>", "<cmd>vertical resize +3<cr>", opts)
map("n", "<A-j>", "<cmd>resize -2<cr>", opts)
map("n", "<A-k>", "<cmd>resize +2<cr>", opts)

-- Move split to another position
map("n", "<leader>sH", "<C-w>H")
map("n", "<leader>sJ", "<C-w>J")
map("n", "<leader>sK", "<C-w>K")
map("n", "<leader>sL", "<C-w>L")

-- Quality of life
map("n", "<Esc>", "<cmd>nohlsearch<cr>")
map("n", "<leader>w", "<cmd>w<cr>")
map("n", "<leader>q", "<cmd>q<cr>")
map("v", "<", "<gv")
map("v", ">", ">gv")

vim.keymap.set("n", "<leader>e", "<cmd>Lexplore<cr>", { desc = "Toggle file tree" })
vim.keymap.set("n", "<leader>E", "<cmd>Lexplore %:p:h<cr>", { desc = "Tree at current file" })

-- Nicer keys inside netrw
vim.api.nvim_create_autocmd("FileType", {
  pattern = "netrw",
  callback = function(ev)
    local o = { buffer = ev.buf, remap = true, silent = true }
    vim.keymap.set("n", "l", "<CR>", o) -- open file or expand directory
    vim.keymap.set("n", "h", "-", o)    -- go up a directory
    vim.keymap.set("n", "a", "%", o)    -- new file
    vim.keymap.set("n", "A", "d", o)    -- new directory
    vim.keymap.set("n", "r", "R", o)    -- rename
    vim.keymap.set("n", "<Esc>", "<cmd>Lexplore<cr>", o)
  end,
})
