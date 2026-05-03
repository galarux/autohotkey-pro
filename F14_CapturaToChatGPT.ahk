#Requires AutoHotkey v2.0
#SingleInstance Force

F14::
{
    ; 1. Capturar monitor activo sin barra de tareas
    mon := GetMonitorFromActiveWindow()
    MonitorGetWorkArea(mon, &L, &T, &R, &B)

    if !CaptureRectToClipboard(L, T, R - L, B - T)
    {
        MsgBox("No se pudo capturar la pantalla")
        return
    }

    ; 2. Buscar la ventana principal visible de ChatGPT
    hwnd := FindMainChatGPTWindow()
    if !hwnd
    {
        MsgBox("No se encontró la ventana principal de ChatGPT")
        return
    }

    ; 3. Activar ChatGPT
    WinShow("ahk_id " hwnd)
    WinRestore("ahk_id " hwnd)
    WinActivate("ahk_id " hwnd)
    Sleep(300)

    ; 4. Click en la caja de chat, relativo al área cliente
    CoordMode("Mouse", "Client")

    GetClientSize(hwnd, &cw, &ch)

    clickX := cw // 2
    clickY := ch - 65   ; ajusta este valor si hace falta

    Click(clickX, clickY)
    Sleep(150)

    ; 5. Pegar captura
    Send("^v")
}

FindMainChatGPTWindow()
{
    best := 0
    bestArea := 0

    for hwnd in WinGetList("ahk_exe ChatGPT.exe")
    {
        try {
            if WinGetMinMax("ahk_id " hwnd) = -1
                continue

            WinGetPos(, , &w, &h, "ahk_id " hwnd)

            if (w < 400 || h < 300)
                continue

            area := w * h
            if area > bestArea
            {
                bestArea := area
                best := hwnd
            }
        }
    }

    return best
}

GetMonitorFromActiveWindow()
{
    hwnd := WinGetID("A")
    WinGetPos(&x, &y, &w, &h, "ahk_id " hwnd)

    px := x + w // 2
    py := y + h // 2

    count := MonitorGetCount()

    Loop count
    {
        MonitorGet(A_Index, &L, &T, &R, &B)
        if (px >= L && px <= R && py >= T && py <= B)
            return A_Index
    }

    return 1
}

CaptureRectToClipboard(x, y, w, h)
{
    hdcScreen := DllCall("GetDC", "ptr", 0, "ptr")
    hdcMem := DllCall("gdi32\CreateCompatibleDC", "ptr", hdcScreen, "ptr")
    hbm := DllCall("gdi32\CreateCompatibleBitmap", "ptr", hdcScreen, "int", w, "int", h, "ptr")
    old := DllCall("gdi32\SelectObject", "ptr", hdcMem, "ptr", hbm, "ptr")

    DllCall("gdi32\BitBlt"
        , "ptr", hdcMem
        , "int", 0
        , "int", 0
        , "int", w
        , "int", h
        , "ptr", hdcScreen
        , "int", x
        , "int", y
        , "uint", 0x00CC0020)

    DllCall("gdi32\SelectObject", "ptr", hdcMem, "ptr", old)
    DllCall("gdi32\DeleteDC", "ptr", hdcMem)
    DllCall("ReleaseDC", "ptr", 0, "ptr", hdcScreen)

    if !DllCall("OpenClipboard", "ptr", A_ScriptHwnd)
        return false

    DllCall("EmptyClipboard")
    ok := DllCall("SetClipboardData", "uint", 2, "ptr", hbm, "ptr")
    DllCall("CloseClipboard")

    if !ok
        DllCall("gdi32\DeleteObject", "ptr", hbm)

    return ok
}

GetClientSize(hwnd, &w, &h)
{
    rect := Buffer(16, 0)
    DllCall("GetClientRect", "ptr", hwnd, "ptr", rect)
    w := NumGet(rect, 8, "int")
    h := NumGet(rect, 12, "int")
}