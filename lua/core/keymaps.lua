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
