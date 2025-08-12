-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- untuk mengembalikan keymap s untuk delete karakter, dan masuk mode insert
-- karena sebelumnya terpakai oleh plugins lain untuk fungsi 'flash'
vim.keymap.del("n", "s")


-- untuk mengembalikan keymap S untuk change line, dan masuk mode insert
-- karena sebelumnya terpakai oleh plugins 'flash treesiter'
vim.keymap.del("n", "S")
vim.keymap.del("x", "S")
vim.keymap.del("o", "S")


-- menambahkan keymaps loncat ke pendefinisian fungsi
-- Misal pakai <leader>j untuk "jump"
vim.keymap.set('n', '<leader>j', vim.lsp.buf.definition, { desc = "Go to definition" })