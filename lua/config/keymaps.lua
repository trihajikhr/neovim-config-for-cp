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

