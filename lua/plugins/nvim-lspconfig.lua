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

          -- Menjalankan clangd dengan fitur indexing otomatis di background, supaya navigasi 
          -- (go to definition, find references) jadi lebih cepat dan akurat di seluruh project.
          -- cmd = { "clangd", "--background-index" },
          cmd = {
            "clangd", 
            "--clang-tidy",
            "--enable-config", -- baca file .clang-tidy
            "--header-insertion=never",
          },
          filetypes = { "c", "cpp", "objc", "objcpp" },
          -- kamu bisa tambahkan opsi lain di sini
        },
      },
    },
  },
}
