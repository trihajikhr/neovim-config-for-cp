return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "cpp",
        "c",
        "query",
        "regex",
        "tsx",
        "typescript",
        "vim",
        "yaml",
      },
      highlight = {
        enable = true,
        use_languagetree = true,  -- incremental parsing, mencegah error end_col
      },
      indent = {
        enable = true,  -- auto indent berdasarkan treesitter
      },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "gnn",
          node_incremental = "grn",
          node_decremental = "grm",
          scope_incremental = "grc",
        },
      },
      autopairs = { enable = true },  -- kalau pakai plugin autopairs
    },
  },
}