-- lua/plugins/nvim-lspconfig.lua

-- /------------------------------
  -- https://github.com/neovim/nvim-lspconfig
-- \------------------------------

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          filetypes = { "c", "cpp", "objc", "objcpp" },
          -- kamu bisa tambahkan opsi lain di sini
        },
      },
    },
  },
}
