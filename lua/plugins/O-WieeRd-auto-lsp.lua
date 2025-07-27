-- /------------------------
  -- https://github.com/WieeRd/auto-lsp.nvim
--\ ------------------------


return {
  {
    "WieeRd/auto-lsp.nvim",
    dependencies = { "neovim/nvim-lspconfig" },
    event = "VeryLazy",
    opts = {},
    config = function()
      -- Aktifkan update diagnostic saat mengetik
      vim.diagnostic.config({
        update_in_insert = true,
        virtual_text = true,
        signs = true,
        underline = true,
      })
    end,
  },
}