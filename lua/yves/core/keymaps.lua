vim.g.mapleader = " "

local kmp = vim.keymap

-- general keymaps

kmp.set("i", "jk", "<ESC>")

kmp.set("n", "<leader>nh", ":nohl<CR>")

kmp.set("n", "x", '"_x')

kmp.set("n", "<leader>+", "<C-a>")
kmp.set("n", "<leader>-", "<C-x>")

-- nvim-tree
kmp.set("n", "<leader>e", ":Neotree toggle<CR>")

-- telescope
kmp.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>")
kmp.set("n", "<leader>fs", "<cmd>Telescope live_grep<cr>")
kmp.set("n", "<leader>fc", "<cmd>Telescope grep_string<cr>")

-- Navigate vim panes better
kmp.set('n', '<c-k>', ':wincmd k<CR>')
kmp.set('n', '<c-j>', ':wincmd j<CR>')
kmp.set('n', '<c-h>', ':wincmd h<CR>')
kmp.set('n', '<c-l>', ':wincmd l<CR>')

kmp.set('n', '<leader>v', '<cmd>vsplit<cr>')
kmp.set('n', '<leader>h', '<cmd>split<cr>')
kmp.set('n', '<leader>x', '<cmd>close<cr>')
