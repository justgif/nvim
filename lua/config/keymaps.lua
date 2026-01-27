-- Set <space> as the leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

map("n", "<leader><CR>", ":source $MYVIMRC<CR>", { desc = "Source $MYVIMRC" })

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear Search Highlights" })

map("n", "<C-h>", "<C-w>h", { desc = "Focus Left Window" })
map("n", "<C-j>", "<C-w>j", { desc = "Focus Lower Window" })
map("n", "<C-k>", "<C-w>k", { desc = "Focus Upper Window" })
map("n", "<C-l>", "<C-w>l", { desc = "Focus Right Window" })

map("n", "<leader>E", ":Ex .<CR>", { desc = "[E]xplore Working Directory" })
map("n", "<leader>e", ":Ex<CR>", { desc = "[E]xplore Current Directory" })

map("n", "<leader>L", ":Lazy<CR>", { desc = "[L]azy" })
map("n", "<leader>M", ":Mason<CR>", { desc = "[M]ason" })

map("n", "<leader>R", ":%s/<C-r><C-w>//gc<Left><Left><Left>", { desc = "[R]eplace Word" })

map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Terminal Mode To Normal Mode" })
