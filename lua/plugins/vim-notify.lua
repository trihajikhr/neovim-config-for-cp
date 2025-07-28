-- nvim/lua/plugins/notify.lua (atau langsung di init.lua/plugins.lua Anda)

return {
  "rcarriga/nvim-notify",
  -- Pastikan dimuat saat Neovim startup agar langsung aktif
  lazy = false,
  config = function()
    vim.notify = require("notify") -- Menimpa fungsi vim.notify bawaan dengan nvim-notify

    vim.notify.setup({
      stages = "fade_in_slide_out", -- Animasi: muncul memudar, lalu geser keluar
      timeout = 100, -- Notifikasi hilang setelah 3 detik (3000 ms)
      max_height = function()
        return math.floor(vim.opt.lines:get() * 0.75)
      end, -- Maksimal 75% tinggi layar
      max_width = function()
        return math.floor(vim.opt.columns:get() * 0.75)
      end, -- Maksimal 75% lebar layar

      -- Posisi notifikasi (kanan bawah adalah yang paling umum dan rapi)
      top_l = false,
      top_r = false,
      bottom_l = false,
      bottom_r = true, -- Tampilkan di kanan bawah

      -- Warna latar belakang
      -- Untuk transparan, penting agar 'transparent.nvim' mengenali grup highlight NotifyBackground
      -- Jika Anda ingin background warna tertentu dari nvim-notify, atur di sini:
      -- background_colour = "#000000", -- Contoh: hitam solid, ganti sesuai selera
      -- Jika Anda ingin transparan penuh via transparent.nvim, pastikan 'NotifyBackground' ada di extra_groups

      -- Kustomisasi ikon (membutuhkan Nerd Fonts!)
      icons = {
        ERROR = " ", -- Ikon error (misalnya lingkaran X)
        WARN = " ", -- Ikon peringatan (segitiga seru)
        INFO = " ", -- Ikon info (lingkaran i)
        DEBUG = " ", -- Ikon debug (serangga)
        TRACE = "󰟒 ", -- Ikon trace
      },

      -- Custom render function (lebih lanjut, bisa diabaikan dulu)
      -- render = "default", -- Bisa juga 'minimal' atau fungsi custom Anda sendiri

      -- Filter notifikasi
      -- filter = vim.log.levels.INFO, -- Hanya tampilkan INFO ke atas (WARN, ERROR)
    })

    -- Opsional: Contoh penggunaan untuk melihat bagaimana notifikasi baru terlihat
    vim.api.nvim_create_autocmd("VimEnter", {
      group = vim.api.nvim_create_augroup("MyNotifyTest", { clear = true }),
      callback = function()
        vim.notify("Nvim-Notify berhasil dimuat dan siap!", vim.log.levels.INFO, { title = "Setup Sukses!" })
        -- vim.notify("Ini adalah peringatan!", vim.log.levels.WARN)
        -- vim.notify("Ini adalah pesan error yang penting.", vim.log.levels.ERROR)
      end,
    })
  end,
}

