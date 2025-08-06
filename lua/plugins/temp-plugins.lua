return {
  -- Lua
  -- mode zen mode
  {
    "folke/zen-mode.nvim",
    opts = {
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
    },
  },

  -- menambah garis column di workspace
  {
    "lukas-reineke/virt-column.nvim",
    opts = {},
  },

  -- plugins untuk mempecantik terminal didalam neovim
  { "akinsho/toggleterm.nvim", version = "*", config = true },
  { "nvim-tree/nvim-web-devicons", lazy = true },

  {
    "kylechui/nvim-surround",
    version = "^3.0.0", -- Use for stability; omit to use `main` branch for the latest features
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup({
        -- Configuration here, or leave empty to use defaults
      })
    end,
  },
}
