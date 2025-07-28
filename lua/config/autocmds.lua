-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- SETTINGAN SUPAYA LUALINE TETAP HITAM SOLID WALAUPUN COLORCHEME DI BUAT TRANSPARAN
-- Cara ini lebih baik karena mengambil warna dari tema tokyonight itu sendiri
-- Mengakses palet warna tokyonight
local colors = require("tokyonight.colors").setup({ style = "night" })
local bg_color = colors.bg_dark or "#2d3149" -- Fallback jika tidak ditemukan

-- Set background untuk StatusLine dan StatusLineNC
vim.api.nvim_set_hl(0, "StatusLine", { fg = colors.fg, bg = bg_color, bold = true })
vim.api.nvim_set_hl(0, "StatusLineNC", { fg = colors.fg_gutter, bg = bg_color })
