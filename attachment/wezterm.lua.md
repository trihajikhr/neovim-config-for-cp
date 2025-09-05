local wezterm = require 'wezterm'

--PAKSA judul jendela (static)
wezterm.on("format-window-title", function(tab, pane, _, _, _)
  return "Riveris"
end)

return {
  default_prog = { "pwsh.exe", "-NoLogo" },

  -- pakai native title bar (bisa drag + ada tombol)
  window_decorations = "TITLE | RESIZE",

  -- visual
  window_background_opacity = 0.75,
  --win32_system_backdrop = "Acrylic",
  -- win32_system_backdrop = "Mica",

  -- font & tema
  font = wezterm.font("JetBrainsMono NF Medium"),
  font_size = 10.0,
  --color_scheme = "Gruvbox Dark",
  color_scheme = "Solarized Dark",

  enable_tab_bar = false,
  -- enable_tab_bar = true,

  -- bentuk cursor: "Block", "Underline", atau "Bar"
  --default_cursor_style = "BlinkingBar",
  default_cursor_style = "BlinkingBlock",
  force_reverse_video_cursor = true,

  animation_fps = 60,
  cursor_blink_rate = 500,
  cursor_blink_ease_in = 'Constant',
  cursor_blink_ease_out = 'Constant',

  -- warna cursor (default biasanya ikut theme)
  window_padding = {
    left = 0,
    right = 0,
    top = 0,
    bottom = 0,
  },

  colors = {
    cursor_fg = "black",   -- warna teks di bawah cursor
    cursor_bg = "white",   -- warna cursor
    cursor_border = "white",
  },

  keys = {
    -- Split vertical (ke kanan)
    { key = "v", mods = "CTRL|ALT", action = wezterm.action.SplitHorizontal { domain = "CurrentPaneDomain" } },

    -- Split horizontal (ke bawah)
    { key = "h", mods = "CTRL|ALT", action = wezterm.action.SplitVertical { domain = "CurrentPaneDomain" } },

    -- Matikan pane aktif
    { key = "w", mods = "CTRL|ALT", action = wezterm.action.CloseCurrentPane { confirm = false }, },

    -- Pindah antar pane
    { key = "LeftArrow",  mods = "ALT", action = wezterm.action.ActivatePaneDirection "Left" },
    { key = "RightArrow", mods = "ALT", action = wezterm.action.ActivatePaneDirection "Right" },
    { key = "UpArrow",    mods = "ALT", action = wezterm.action.ActivatePaneDirection "Up" },
    { key = "DownArrow",  mods = "ALT", action = wezterm.action.ActivatePaneDirection "Down" },
  },
}
