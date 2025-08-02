-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- konfigurasi atur jarak tab
local opt = vim.opt

vim.opt.tabstop = 4 -- jumlah spasi untuk tab
vim.opt.shiftwidth = 4 -- jumlah spasi untuk indentasi auto (<< dan >>)
vim.opt.expandtab = true -- gunakan spasi, bukan karakter tab
vim.opt.smartindent = true -- auto indentasi berdasarkan konteks

-- 2 konfigurasi untuk membuat auto complete box (nvim-cmp) transparan
vim.opt.pumblend = 0
vim.opt.winblend = 0

-- terminal nvim akan selalu membuka terminal yang sama dengan terminal default sistem.
-- untuk bisa mengaturnya, gunakan ini. Terminal sekarang akan menggunakan powershell 
-- vim.o.shell = "powershell"

-- supaya neovim menggunakan terminal terbaru dan terbaik untuk terminal buffer, yaitu pwsh 
-- powershell crossplatform versi 7, dan terbaru. Link: https://github.com/PowerShell/PowerShell
-- Bisa juga diinstall via microsoft store, dan cari "powershell" / "powershell 7" / "powershell core"
-- pastikan instalasi berjalan dengan mengetikan "pwsh" pada terminal, dan muncul versinya.
vim.opt.shell = "pwsh"
vim.opt.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command"
vim.opt.shellquote = ""
vim.opt.shellxquote = ""
