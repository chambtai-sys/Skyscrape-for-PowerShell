# Skyscrape for PowerShell — moved 🏙️

```text
               ╷               ╷
              ▄▄▄             ▄▄▄
      ▄▄▄     █░█     ▄▄▄     █░█
      █░█ ▄▄▄ █░█ ▄▄▄ █░█     █░█ ▄▄▄
  ▄▄▄ █░█ █░█ █░█ █░█ █░█ ▄▄▄ █░█ █░█
  █░█ █░█ █░█ █░█ █░█ █░█ █░█ █░█ █░█
  ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀
┌───┬───┬───┬───┬───┬───┬───┬───┬───┐
│ S │ K │ Y │ S │ C │ R │ A │ P │ E │
└───┴───┴───┴───┴───┴───┴───┴───┴───┘
   design your keyboard like a skyline
```

## This project now lives in the main Skyscrape repo

👉 **[github.com/chambtai-sys/Skyscrape](https://github.com/chambtai-sys/Skyscrape)**
— PowerShell edition: [`powershell/`](https://github.com/chambtai-sys/Skyscrape/tree/main/powershell)

Skyscrape **2.0.0** is stable and out of beta 🎉 The Python and
PowerShell editions merged into one repo with shared presets
(QWERTY, Colemak, Dvorak, Workman), so this repository is now just
this signpost. Everything the beta did is still there, plus:

- Interactive editor with Base/Shift/AltGr layers, remap and swap
- Silent export: `.\Skyscrape.ps1 -Preset colemak -ExportFormat reg -OutPath colemak.reg`
- Registry scancode apply (`-ApplyRegistry`, admin + reboot)
- Export to `.reg`, `.klc`, `.ps1` emulator and shared `.json`
- Windows PowerShell 5.1 and PowerShell 7, with tests in CI

## History

Skyscrape for PowerShell began here as a beta built by Perseu with
[Jules](https://jules.google) (Google Labs' coding agent). The merge
into the main repo is Project P.J rescue #6/#7 — **Peace, Jules 🖐😌**
The commit history of this repo is preserved; only the code moved.

MIT licensed, same as the main repo.
