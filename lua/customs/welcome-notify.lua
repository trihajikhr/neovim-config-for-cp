-- C:\Users\ASUS\AppData\Local\nvim\lua\customs\welcome_message.lua
-- Ini akan menjadi entri plugin yang dimuat oleh LazyVim

return {
  -- Definisikan ini sebagai plugin dummy
  "my-personal-config/welcome-message", -- Ganti dengan nama unik sesuai keinginan Anda
                                        -- (Ini tidak perlu ada di GitHub, hanya penamaan untuk LazyVim)
  lazy = false, -- Pastikan ini dimuat saat startup
  -- Pastikan ini dimuat SETELAH nvim-notify
  after = "rcarriga/nvim-notify",

  config = function()
    -- Pesan ini akan muncul setelah nvim-notify siap
    vim.defer_fn(function()
      vim.notify("👋 Selamat datang, siap coding C++🚀!", vim.log.levels.INFO, { title = "Hello Again!" })
    end, 200)
  end,
}