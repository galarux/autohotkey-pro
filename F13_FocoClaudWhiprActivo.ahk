#Requires AutoHotkey v2.0
#SingleInstance Force

global isRecording := false
global busy := false

$F13::
{
    global isRecording, busy

    if busy
        return

    busy := true

    if !WinExist("ahk_exe Code.exe")
    {
        MsgBox("VS Code no está abierto")
        busy := false
        return
    }

    WinActivate("ahk_exe Code.exe")
    WinWaitActive("ahk_exe Code.exe", , 2)

    Sleep(250)

    ; Foco Claude
    Send("^+!x")
    Sleep(500)

    if (!isRecording)
    {
        ; START Whisper
        Send("^#{Space}")   ; Ctrl + Win + Space
        isRecording := true
        SoundBeep(750, 80)
    }
    else
    {
        ; STOP Whisper
        Send("^#{Space}")
        isRecording := false

        ; Esperar a que Whisper inserte texto
        Sleep(1500)

        ; Reenfocar Claude (muy importante)
        WinActivate("ahk_exe Code.exe")
        Sleep(200)

        Send("^+!x")
        Sleep(300)

        ; Enviar
        SendEvent("^{Enter}")
        SoundBeep(1000, 80)
    }

    Sleep(300)
    busy := false
}