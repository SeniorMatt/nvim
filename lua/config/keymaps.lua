-- Map movement
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

local modes = { "i", "c" }
vim.keymap.set(modes, "<C-h>", "<Left>")
vim.keymap.set(modes, "<C-j>", "<Down>")
vim.keymap.set(modes, "<C-k>", "<Up>")
vim.keymap.set(modes, "<C-l>", "<Right>")

-- Map Ctrl+C to behave like Esc
vim.keymap.set("i", "<C-c>", "<Esc>")

-- Space Y copies in to the clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { noremap = true, silent = true })

-- Nvim restart
vim.keymap.set("n", "<leader>r", "<cmd>restart<cr>")

-- Telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
