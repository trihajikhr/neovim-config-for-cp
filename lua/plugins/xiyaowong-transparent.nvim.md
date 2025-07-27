-- nvim/lua/

-- /--------------------------------------------------
    -- https://github.com/xiyaowong/transparent.nvim
-- \--------------------------------------------------

return {
    {
    "xiyaowong/transparent.nvim",

    priority = 1000, -- pastikan dijalankan awal
    config = function()
        require("transparent").setup({
        -- extra_groups = {
        --     "NormalFloat",      -- panel plugin seperti Lazy, Mason, dll.
        --     "NvimTreeNormal",   -- panel file tree
        --     "TelescopeNormal",  -- Telescope
        --     "TelescopeBorder",
        --     "FloatBorder",      -- border jendela mengambang
        --     "WhichKeyFloat",
        -- },



        -- Di konfigurasi transparent.nvim Anda
        extra_groups = {
            "NormalFloat",        -- panel plugin seperti Lazy, Mason, dll.
            "NvimTreeNormal",     -- panel file tree
            "TelescopeNormal",    -- Telescope
            "TelescopeBorder",
            "FloatBorder",        -- border jendela mengambang
            "WhichKeyFloat",
            "NotifyBackground",   -- Untuk nvim-notify
            "NotificationBackground", -- Beberapa plugin/tema mungkin pakai ini
            "NotifyFLOAT",        -- Jika nvim-notify pakai ini
            -- TAMBAHAN: Grup untuk popup/menu generik
            "Pmenu",              -- Latar belakang popup/menu
            "PmenuSel",           -- Item terpilih di popup/menu
            "PmenuSbar",          -- Scrollbar di popup/menu
            "PmenuThumb",         -- Thumb scrollbar di popup/menu
            "PopupNotification",  -- Nama generik lain untuk notifikasi pop-up
            "NvimInternalError",  -- Untuk pesan error internal
            "ErrorMsg",           -- Untuk pesan error umum
            "WarningMsg",         -- Untuk pesan peringatan umum
        },





        exclude_groups = {},

        on_clear = function()
            -- opsional, kalau mau jalankan sesuatu setelah clear
        end,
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

        -- Jadikan semua highlight "lualine" juga transparan
        require("transparent").clear_prefix("lualine")
        require("transparent").clear_prefix("BufferLine")
        require("transparent").clear_prefix("NeoTree")

        -- Jalankan secara otomatis saat startup
        vim.cmd("TransparentEnable")
    end,
    }   
}