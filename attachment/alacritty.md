[window]
# title = "Alacritty"
title = "Riveris"
dynamic_title = false
decorations = "full"
opacity = 0.70
blur = true
startup_mode = "Windowed"  # Bukan "Maximized" atau "Fullscreen"

[font]
#normal = { family = "FiraCode Nerd Font Mono", style = "Medium" }
normal = { family = "JetBrainsMonoNL NFM", style = "Bold" }
size = 10.0
builtin_box_drawing = true

[colors.primary]
background = "#000000"
foreground = "#ffffff"

[colors.cursor]
text = "CellBackground"
cursor = "#ffffff"

[env]
TERM = "xterm-256color"

[terminal]
shell = "pwsh"