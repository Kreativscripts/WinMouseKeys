#Requires AutoHotkey v2.0
#SingleInstance Force

; Mouse side buttons
XButton1::Send "."
XButton2::Send ","

; Optional hotkey to exit (Ctrl + Alt + Esc)
^!Esc::ExitApp
