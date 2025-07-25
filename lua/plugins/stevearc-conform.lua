-- lua/plugins/stevearc-conform.lua
-- repository asal:

-- /---------------------------------------
  -- https://github.com/stevearc/conform.nvim
-- \----------------------------------------

return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "isort", "black" },
        rust = { "rustfmt" },
        javascript = { "prettierd", "prettier" },
        cpp = { "clang-format" },
        c = { "clang-format" },
        h = { "clang-format" },
      },
    },
    enabled = true,
  }
}
