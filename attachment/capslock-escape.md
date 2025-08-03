; Versi AHK v2

CapsLock::Send "{Escape}"

+CapsLock::{
    state := GetKeyState("CapsLock", "T")
    SetCapsLockState(!state)
}
