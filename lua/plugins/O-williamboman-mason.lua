-- File: lua/plugins/williamboman-mason.lua
-- Repository asli, untuk bantu setting configurasi:

-- /-------------------------------------------
  -- https://github.com/mason-org/mason.nvim
-- \-------------------------------------------


return{ 
  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      -- tambahkan tools ke daftar ensure_installed
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "stylua",
        "shellcheck",
        "shfmt",
        "flake8",
        "clang-format",
        "clangd",
        "codelldb",
        "cpplint",
      })
    end,
  }, 
  {
      "mason-org/mason.nvim",
      opts = {
          ui = {
              icons = {
                  package_installed = "✓",
                  package_pending = "➜",
                  package_uninstalled = "✗"
              }
          }
      }
  }
}

