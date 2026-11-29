local map = vim.keymap.set

map("t", "<esc><esc><esc>", "<C-\\><C-n>", { silent = true })

-- Delete without writing to register.
map("n", "<leader>dd", '"_d')
map("v", "<leader>dd", '"_d')
