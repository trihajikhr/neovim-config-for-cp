-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Untuk menampilkan menu completion dan memilih secara manual
vim.opt.completeopt = { 'menu', 'menuone' }
-- Jangan pakai 'noselect' lagi karena kita ingin native completion memilih yang terbaik.

-- Menggunakan LSP sebagai sumber utama omnicompletion
vim.opt.omnifunc = 'v:lua.vim.lsp.omnifunc'