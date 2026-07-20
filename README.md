# Skyscrape for PowerShell

```text
      .---.
     /     \
     | [B] |     ____  _
    /| [E] |\   / ___|| | ___ _   _ ___  ___ _ __ __ _ _ __   ___
   / | [T] | \  \___ \| |/ / | | | / __|/ __| '__/ _` | '_ \ / _ \
  /__| [A] |__\  ___) |   <| |_| \__ \ (__| | | (_| | |_) |  __/
 |             ||____/|_|\_\\__, |___/\___|_|  \__,_| .__/ \___|
 |   _     _   |            |___/                   |_|
 |  [_]   [_]  |  ===============================================
 |  [_]   [_]  |           KEYBOARD LAYOUT GENERATOR
 |             |  ===============================================
 ================================================================
```

**Skyscrape for PowerShell** is a powerful, visual, and highly customizable developer tool to craft, edit, and export bespoke keyboard layouts directly inside PowerShell. Whether you want to master **Colemak**, shift to **Dvorak**, optimize with **Workman**, swap your modifier keys (like Caps Lock and Left Control), or design a brand new layout from scratch, Skyscrape gives you a comprehensive suite of utilities to make it happen.

---

## 🚀 Key Features

* **Visual Interactive Console Editor**: A beautiful, terminal-drawn visual layout editor displaying physical keyboard maps in real-time. Change view states between **Base**, **Shift**, and **AltGr** on the fly.
* **Low-Level Registry Remapping (`.reg`)**: Generate robust Windows Registry `Scancode Map` binary `.reg` files to remap physical keys (e.g., Caps Lock to Left Control/Escape) with instant application.
* **Driver-Level MSKLC Source Generation (`.klc`)**: Create compliant Microsoft Keyboard Layout Creator `.klc` files to build fully native Windows kernel keyboard drivers.
* **Portable Script Emulators (`.ps1`)**: Generate lightweight PowerShell-driven layout translation scripts that you can run on any machine without installing drivers.
* **Ergonomic Layout Presets**: Out-of-the-box support for loading, comparing, and modifying standard layouts including **QWERTY**, **Colemak**, **Dvorak**, and **Workman**.

---

## 🛠️ Installation & Setup

Simply clone or download this repository, and open an elevated (Administrator) or standard PowerShell terminal in the folder.

No external packages are required! Skyscrape works out of the box on:
* **PowerShell 5.1** (Windows PowerShell)
* **PowerShell 7+** (PowerShell Core on Windows/Linux)

---

## 🎨 Interactive CLI Editor Mode

To launch the full visual layout editor, run the main launcher:

```powershell
.\Skyscrape.ps1
```

This starts the retro-modern console GUI showing the current active layer of your keyboard:

```text
Active View Layer: Base

┌───┬───┬───┬───┬───┬───┬───┬───┬───┬───┬───┬───┬───┬───────┐
│ ` │ 1 │ 2 │ 3 │ 4 │ 5 │ 6 │ 7 │ 8 │ 9 │ 0 │ - │ = │ BACK  │
├───┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─────┤
│ TAB │ q │ w │ e │ r │ t │ y │ u │ i │ o │ p │ [ │ ] │ \  │
├─────┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴┬──┴─────┤
│ CAPS │ a │ s │ d │ f │ g │ h │ j │ k │ l │ ; │ ' │ ENTER  │
├──────┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴─┬─┴────────┤
│ SHIFT  │ z │ x │ c │ v │ b │ n │ m │ , │ . │ / │  SHIFT   │
├──────┬─┴──┬┴───┴───┴───┴───┴───┴───┴───┬┴───┼───┴┬─────────┤
│ CTRL │WIN │ ALT    [       SPACE       ] Alt │WIN │  CTRL   │
└──────┴────┴─────────────────────────────┴────┴────┴─────────┘
```

### Editor Controls
* **`V` (Toggle View Layer)**: Cycles between the **Base** characters, **Shift** characters, and **AltGr** layers.
* **`R` (Remap Key)**: Enter a character (e.g., `q` or `w`) or a Virtual Key name to remap what that key outputs on the active layer.
* **`S` (Swap Keys)**: Swap all layers of two physical keys (e.g., swap `q` and `w`).
* **`K` (Registry Remap)**: Define a low-level physical scancode remap (e.g., map CapsLock `3a` to Escape `01` or Left Control `1d`).
* **`T` (Load Preset Template)**: Reload the keyboard keys back to standard QWERTY, Colemak, Dvorak, or Workman.
* **`E` (Export & Save)**: Export the customized layout to a `.klc` file, a `.reg` registry script, or a portable `.ps1` emulator.
* **`Q` (Quit)**: Save and exit the visual editor.

---

## ⚡ Direct CLI Silent Mode (Scripting)

You can bypass the interactive menu and export keyboard layouts directly via the CLI launcher.

### Examples:

1. **Export a Colemak Registry `.reg` File**:
   ```powershell
   .\Skyscrape.ps1 -Preset Colemak -ExportFormat REG -OutPath .\colemak_remap.reg
   ```

2. **Generate a Dvorak MSKLC `.klc` Source File**:
   ```powershell
   .\Skyscrape.ps1 -Preset Dvorak -ExportFormat KLC -OutPath .\dvorak_driver.klc
   ```

3. **Directly Compile & Apply Registry Remaps (Requires Administrator)**:
   ```powershell
   .\Skyscrape.ps1 -Preset Colemak -ExportFormat REG -OutPath .\applied_layout.reg -ApplyRegistry
   ```

---

## 🧩 Applying Your Custom Layouts

### 1. Driver-Level Layouts via MSKLC (.klc)
To install a driver-level layout that works natively in Windows:
1. Export a `.klc` file using Skyscrape (e.g. `colemak.klc`).
2. Download and install [Microsoft Keyboard Layout Creator (MSKLC)](https://www.microsoft.com/en-us/download/details.aspx?id=102134).
3. Open MSKLC, click `File` -> `Load Source File...` and select your exported `.klc` file.
4. Customize or click `Project` -> `Build DLL and Setup Package`.
5. Run `setup.exe` in the generated folder to install your custom layout driver natively!

### 2. Registry Scancode Remaps (.reg)
Registry remaps apply at the keyboard controller layer, allowing immediate physical key swaps (e.g., swapping Caps Lock and Left Control):
1. Export a `.reg` file (e.g. `caps_swap.reg`) using Skyscrape.
2. Double-click the `.reg` file to import it into your Registry.
3. Log out and back in (or restart your computer) to experience your newly applied physical layout layer.

---

## 📦 Exported PowerShell Cmdlets

When importing the module (`Import-Module .\Skyscrape.psd1`), you gain access to programmatic commands to script keyboard layout generators:

* **`Get-SkyscrapeLayout [[-Preset] <String>]`**: Loads a layout preset object (QWERTY, Colemak, Dvorak, Workman).
* **`New-SkyscrapeLayout [-Name] <String> [[-Description] <String>] [-BaseOnPreset <String>]`**: Creates a customized layout from scratch.
* **`Export-SkyscrapeLayout [-Layout] <Object> [-Path] <String> [-Format <String>] [-Apply]`**: Compiles and writes the layout to disk.
* **`Edit-SkyscrapeLayout [[-Layout] <Object>]`**: Launches the visual interactive editor terminal loop.
* **`Show-SkyscrapeLogo`**: Displays the custom Skyscrape skyscraper ASCII art and beta badge.

---

## 📄 License

This project is open-source and licensed under the **MIT License**. See the `LICENSE` file for more details. Developed with ❤️ by **Perseu** (2026).
