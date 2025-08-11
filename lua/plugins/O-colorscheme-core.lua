-- nvim/lua/

-- /--------------------------------------------------
-- https://github.com/xiyaowong/transparent.nvim
-- \--------------------------------------------------

-- Cara mengatur transparans manual
  -- pilih_transparansi = false -> solid
  -- pilih_transparansi = true -> transparent


  -- pilih salah satu dari plugins colorscheme yang ada!
  
local pilih_transparansi = false

return {
  -- {
  --   "folke/tokyonight.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   opts = {
  --     style = "night",
  --     transparent = pilih_transparansi, -- PENGATUR TRANSPARANSI 1
  --     -- kalau perlu override highlight:
  --     on_highlights = function(hl, c)
  --       if pilih_transparansi then
  --         hl.Normal = { bg = "none" }
  --         hl.NormalFloat = { bg = "none" }
  --         hl.FloatBorder = { bg = "none" }
  --         hl.Pmenu = { bg = "none" }
  --       end
  --     end
  --   },
  -- },



  -- {
  --   "Yazeed1s/minimal.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   config = function()
  --     vim.cmd.colorscheme("minimal")
  --   end,
  -- },



  {
  "morhetz/gruvbox",
  lazy = false, -- biar langsung load
  priority = 1000, -- pastiin ke-load sebelum plugin lain
  config = function()
    vim.o.background = "dark" -- atau "light"
    vim.cmd.colorscheme("gruvbox")
  end,
},

  -- pengatur transparansi!
  {
    "xiyaowong/transparent.nvim",
    enabled = pilih_transparansi, -- PENGATUR TRANSPARANSI 2

    priority = 1000, -- pastikan dijalankan awal
    config = function()
      require("transparent").setup({
        extra_groups = {
          "NormalFloat", -- panel plugin seperti Lazy, Mason, dll.
          "NvimTreeNormal", -- panel file tree
          "TelescopeNormal", -- Telescope
          "TelescopeBorder",
          "FloatBorder", -- border jendela mengambang
          "WhichKeyFloat",
        },
        --     exclude_groups = {},

        --     on_clear = function()
        --         -- opsional, kalau mau jalankan sesuatu setelah clear
        --     end,
      })

      -- Buat highlight bufferline transparan juga (jika kamu pakai bufferline)
      local ok, bufferline = pcall(require, "bufferline.config")
      if ok then
        vim.g.transparent_groups = vim.list_extend(
          vim.g.transparent_groups or {},
          vim.tbl_map(function(v)
            return v.hl_group
          end, vim.tbl_values(bufferline.highlights))
        )
      end

      --     -- Jadikan semua highlight "lualine" juga transparan
      --     require("transparent").clear_prefix("lualine")
      --     require("transparent").clear_prefix("BufferLine")
      --     require("transparent").clear_prefix("NeoTree")

      -- Jalankan secara otomatis saat startup
      vim.cmd("TransparentEnable")
    end,
  },
}