-- customs/welcome_message.lua
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    vim.defer_fn(function()
      require("notify")("👋 Selamat datang, siap coding C++🚀!", vim.log.levels.INFO, {
        title = "Hello Again!",
      })
    end, 200)
  end,
})
