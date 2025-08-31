local projects = require("customs.projects")

return {
  {
    -- Plugins ini adalah plugins ekstra, harus diaktifkan manual dengan
    -- masuk ke :LazyExtras, lalu cari ui.alpha, lalu aktifkan (enabled)
    -- dengan cara tekan (x). Lalu restart nvim!
    "goolord/alpha-nvim",
    enabled = true,
    event = "VimEnter",
    init = false,
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      local function centered_datetime()
        local time_str = os.date(" %A, %d %B %Y   %H:%M:%S")
        local display_width = vim.fn.strdisplaywidth(time_str)
        -- hitung panjang baris header terpanjang (contohnya 80)
        local max_width = 64 -- kamu bisa ganti dengan panjang baris header terpanjang
        local padding = math.floor((max_width - display_width) / 2)
        return string.rep(" ", padding) .. time_str
      end

      local logo = [[  
 #                                                          %
.@.                                                         #* 
:@=                                                         @% 
-@@                                                        +@%  
:@@#                                                      .@@#  
 @@@#                                                    :@@@= 
 +@@@@=.  :=+++=:.                           .-=+*+-  .-*@@@@  
  @@@@@@@@@+   :@@@@@@-                .*@@@@@+   -@@@@@@@@@=  
  -@@@@@@@@@@@@-   -@@@@@#          -@@@@@*   .%@@@@@@@@@@@@ 
   +@@@@@@%@@@@@@@:   =@@@@@:     *@@@@%.   *@@@@@@@#@@@@@@  
    =@@@@@=  +@@@@@@-   :@@@@@  -@@@@#    %@@@@@%.  @@@@@@   
     .@@@@@ %@: =@@@@@:   -@@@@@@@@#    %@@@@%  #@.-@@@@#   
    . *@@@# @@. +..@@@@@    #@@@@@.   =@@@@= +: @@..@@@@ :  
     %%@@@@.@@ =@@@- %@@@.   =@@@    %@@@-.%@@@ *@==@@@@@:  
      @@@@@+@@-.@@@@@  @@@=   .*    @@@= #@@@@= @@=@@@@@.  
       #@@@@%@@#  ::    =@@-       @@@ .  .-. -@@@@@@@@. 
        .@@@@@@@@@@@@@@@+ @@:     @@-:@@@@@@@@@@@@@@@+ 
          .@@@@@@@@@@@@@@@.%@    +@:=@@@@@@@@@@@@@@= 
             .%@@@@@@@@@@@@ *-   % +@@@@@@@@@@@@-  
                  .:-==-:.   :  .    :-===-:    


    ]]

      dashboard.section.header.val = vim.split(logo .. "\n" .. centered_datetime(), "\n")
    -- stylua: ignore
    dashboard.section.buttons.val = {
      dashboard.button("f", " " .. " Find file",       "<cmd> lua LazyVim.pick()() <cr>"),
      dashboard.button("n", " " .. " New file",        [[<cmd> ene <BAR> startinsert <cr>]]),
      dashboard.button("p", " " .. " Custom Project", function()
				projects.open()
			end),
      dashboard.button("o", " " .. " Git Project",    [[<cmd> lua Snacks.picker.projects() <cr>]]),
      dashboard.button("r", " " .. " Recent files",    [[<cmd> lua LazyVim.pick("oldfiles")() <cr>]]),
      dashboard.button("g", " " .. " Find text",       [[<cmd> lua LazyVim.pick("live_grep")() <cr>]]),
      dashboard.button("c", " " .. " Config",          "<cmd> lua LazyVim.pick.config_files()() <cr>"),
      dashboard.button("s", " " .. " Restore Session", [[<cmd> lua require("persistence").load() <cr>]]),
      dashboard.button("x", " " .. " Lazy Extras",     "<cmd> LazyExtras <cr>"),
      dashboard.button("l", "󰒲 " .. " Lazy",            "<cmd> Lazy <cr>"),
      dashboard.button("q", " " .. " Quit",            "<cmd> qa <cr>"),
    }

      dashboard.section.footer.val = {
        "",
        "",
        "“Let your plans be dark and impenetrable as night.” – Sun Tzu",
      }

      for _, button in ipairs(dashboard.section.buttons.val) do
        button.opts.hl = "AlphaButtons"
        button.opts.hl_shortcut = "AlphaShortcut"
      end

      dashboard.section.header.opts.hl = "AlphaHeader"
      dashboard.section.buttons.opts.hl = "AlphaButtons"
      dashboard.section.footer.opts.hl = "AlphaFooter"
      dashboard.opts.layout[1].val = 8

      -- close Lazy and re-open when the dashboard is ready
      if vim.o.filetype == "lazy" then
        vim.cmd.close()
        vim.api.nvim_create_autocmd("User", {
          once = true,
          pattern = "AlphaReady",
          callback = function()
            require("lazy").show()
          end,
        })
      end

      -- vim.api.nvim_create_autocmd("User", {
      --   once = true,
      --   pattern = "LazyVimStarted",
      --   callback = function()
      --     local stats = require("lazy").stats()
      --     local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
      --     dashboard.section.footer.val = "⚡ Neovim loaded "
      --       .. stats.loaded
      --       .. "/"
      --       .. stats.count
      --       .. " plugins in "
      --       .. ms
      --       .. "ms"
      --     pcall(vim.cmd.AlphaRedraw)
      --   end,
      -- })

      alpha.setup(dashboard.config)
    end,
  },
}