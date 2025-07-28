return {
  { "folke/tokyonight.nvim" }, -- Tokyo Night
  { "catppuccin/nvim", name = "catppuccin" }, -- Catppuccin
  { "morhetz/gruvbox" }, -- Gruvbox
  { "ellisonleao/gruvbox.nvim" }, -- Gruvbox modern (Lua)
  { "shaunsingh/nord.nvim" }, -- Nord
  { "EdenEast/nightfox.nvim" }, -- Nightfox (dengan varian)
  { "rebelot/kanagawa.nvim" }, -- Kanagawa
  { "navarasu/onedark.nvim" }, -- One Dark
  { "rose-pine/neovim", name = "rose-pine" }, -- Rose Pine
  { "sainnhe/everforest" }, -- Everforest

  vim.keymap.set("n", "<leader>m", function()
    local notify = require("notify")
    local schemes = {
      "tokyonight",
      "tokyonight-day",
      "tokyonight-moon",
      "tokyonight-night",
      "tokyonight-storm",
      "catppuccin",
      "catppuccin-latte",
      "catppuccin-frappe",
      "catppuccin-macchiato",
      "catppuccin-mocha",
      "kanagawa",
      "kanagawa-dragon",
      "kanagawa-lotus",
      "gruvbox",
      "nord",
      "nightfox",
      "onedark",
      "rose-pine",
      "everforest",
    }

    local i = 1
    local notify_id = nil -- menyimpan ID notifikasi sebelumnya

    notify_id = notify("Press <Enter> to cycle themes, <Esc> to stop", "info", {
      timeout = 1000,
      title = "Colorscheme Preview",
    })

    vim.keymap.set("n", "<CR>", function()
      vim.cmd("colorscheme " .. schemes[i])
      notify_id = notify("Colorscheme: " .. schemes[i], "info", {
        timeout = 1000,
        title = "Colorscheme Preview",
        replace = notify_id, -- timpa notifikasi sebelumnya
      })
      i = i % #schemes + 1
    end, { buffer = true })

    vim.keymap.set("n", "<Esc>", function()
      notify("Preview ended", "info", {
        timeout = 700,
        title = "Colorscheme Preview",
        replace = notify_id,
      })
      vim.keymap.del("n", "<CR>", { buffer = true })
      vim.keymap.del("n", "<Esc>", { buffer = true })
    end, { buffer = true })
  end, { desc = "Preview all themes" }),
}
