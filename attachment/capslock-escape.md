MsgBox "Script AutoHotkey berhasil dijalankan!"

#Requires AutoHotkey v2.0
#SingleInstance Force

; ===== Toggle ON/OFF semua hotkeys =====
#SuspendExempt
^!p::{                            ; Ctrl+Alt+P
    Suspend(-1)                   ; toggle suspend
    ToolTip "AHK keymaps: " (A_IsSuspended ? "OFF" : "ON"), 10, 10
    SetTimer (() => ToolTip()), -800
}
#SuspendExempt False

; (opsional) Kill switch kalau perlu keluar total
^!q::ExitApp

; ===== Hotkeys kamu (contoh, context Neovim/terminal) =====
#HotIf WinActive("ahk_exe WindowsTerminal.exe") 
    or WinActive("ahk_exe alacritty.exe") 
    or WinActive("ahk_exe nvim-qt.exe")
    or WinActive("ahk_exe wezterm-gui.exe")

CapsLock::Send "{Escape}"
+CapsLock::{
    state := GetKeyState("CapsLock", "T")
    SetCapsLockState(!state)
}
#HotIf