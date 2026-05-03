# AutoHotkey PRO

Scripts de AutoHotkey v2 para automatizar flujos de trabajo con IA (Claude en VS Code y ChatGPT).

## Scripts

### `main.ahk`
Punto de entrada principal. Incluye los dos módulos mediante `#Include`.

### `F13_FocoClaudWhiprActivo.ahk` — Dictado por voz a Claude (VS Code)
Asigna la tecla **F13** para controlar un ciclo de dictado con [Whisper](https://github.com/Const-me/Whisper) directamente en el panel de Claude dentro de VS Code.

- **Primera pulsación:** activa VS Code, enfoca Claude (`Ctrl+Shift+Alt+X`) e inicia la grabación de Whisper (`Ctrl+Win+Space`).
- **Segunda pulsación:** detiene la grabación, espera a que Whisper inserte el texto transcrito, reenfoca Claude y envía el mensaje (`Ctrl+Enter`).

### `F14_CapturaToChatGPT.ahk` — Captura de pantalla a ChatGPT
Asigna la tecla **F14** para capturar el monitor activo y pegarlo en la ventana de ChatGPT.

1. Captura el área de trabajo del monitor donde está la ventana activa.
2. Localiza la ventana principal de la app **ChatGPT** (filtrando por tamaño).
3. La activa, hace clic en la caja de chat y pega la captura con `Ctrl+V`.

## Requisitos

- [AutoHotkey v2.0+](https://www.autohotkey.com/)
- [VS Code](https://code.visualstudio.com/) con la extensión de Claude configurada (atajo `Ctrl+Shift+Alt+X`)
- Whisper con el atajo global `Ctrl+Win+Space`
- App de escritorio [ChatGPT](https://openai.com/chatgpt/download/) instalada

## Uso

Ejecutar `main.ahk` con AutoHotkey v2. Se puede compilar a `main.exe` para iniciarlo sin depender de la instalación de AHK (el `.exe` está excluido del repositorio).
