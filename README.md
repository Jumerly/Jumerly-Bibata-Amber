# Jumerly Bibata Amber
***v1.0, 17-Dec-2026***

A breathtaking, **3D Crystal** Amber edition of the Bibata Modern cursor theme, built primarily for **Linux Mint (Cinnamon Edition)** and compatible with all standard **Linux X11 and Wayland** desktop environments.

---

## Credits & Acknowledgments
* **Custom Variant Author:** Juma Banda (`Jumerly`) and with the help of Gemini
* **Original Bibata Cursor Design:** Based on *Bibata Cursor* by Abdulkaiz Khatri (`ful1e5`), licensed under the GNU General Public License v3.0 (GPL-3.0)

---

## Visual & Technical Highlights (v1.0)
* **3D Crystal-Amber Optics:** Multi-faceted refractive shading, deep mahogany-amber edge thickness, warm golden internal caustic glow, and crisp upper-left glass specular reflections.
* **High-Contrast Black Outline (`#000000`):** Ensures sharp visibility against both light and dark wallpapers or application windows.
* **Smooth Unclipped Drop Shadow:** Padded canvas rendering eliminates edge clipping while preserving soft Gaussian shadow falloff.
* **Calibrated Click Hotspots:** Mathematically adjusted pointer coordinates ensure 100% pixel-accurate clicking across all states.
* **Native Cinnamon Preview Thumbnail:** Includes `cursors/thumbnail.png` so Linux Mint's Themes selector displays an exact preview of the live cursor.

---

## System Compatibility
* **Primary Target:** **Linux Mint (Cinnamon Edition)**
* **Also Compatible With:** Any Linux distribution running **X11 or Wayland** (`Xcursor` standard), including:
    * **Desktop Environments:** GNOME, KDE Plasma, Xfce, MATE, Budgie, LXQt, Pantheon
    * **Window Managers / Compositors:** Sway, Hyprland, i3, Openbox, Wayfire
    * **Distributions:** Linux Mint, Ubuntu, Debian, Fedora, Arch Linux, Manjaro, openSUSE, Pop!_OS
* **Not Compatible With:** Windows or macOS (which use `.cur`/`.ani` and proprietary cursor formats rather than Linux `Xcursor` binaries).

---

## Package Contents
* `Jumerly-Bibata-Amber/` — Complete compiled `Xcursor` theme directory.
* `install.sh` — Interactive installer script for Linux Mint Cinnamon, GNOME, MATE, Xfce, and KDE Plasma.
* `README.md` — Documentation, compatibility guide, and installation instructions.
* `LICENSE` — GNU General Public License v3.0 (GPL-3.0).

---

## How to Install

### Method 1: Automated Installation (Recommended)
1. Extract `Jumerly-Bibata-Amber-v1.0.zip`.
2. Open a terminal inside the extracted folder and run:
   ```bash
   ./install.sh
   ```
3. Choose **Option 1** (current user `~/.icons`) or **Option 2** (system-wide `/usr/share/icons` for root and sandboxed Flatpak/Snap apps).

### Method 2: Manual Installation
1. **Copy the theme folder:**
    * **For your user only:**
     ```bash
     mkdir -p ~/.icons
     cp -r Jumerly-Bibata-Amber ~/.icons/
     ```
    * **System-wide (all users & root/Flatpak apps):**
     ```bash
     sudo cp -r Jumerly-Bibata-Amber /usr/share/icons/
     ```
     <br>
     <br>
     *(You can also simply drag and drop the theme folder, using your file manger, into the directories respectively listed above.)*
     <br>
     <br>
2. **Apply the theme:**
    * **Linux Mint Cinnamon:** Open **System Settings > Themes** and select **Jumerly-Bibata-Amber** under **Mouse Pointer**.
    * **GNOME / MATE / Xfce / KDE:** Open your desktop's **Tweaks**, **Appearance**, or **Cursors** settings and select **Jumerly-Bibata-Amber**.

### Optional: Force Consistent Size Across All Apps
To prevent Flatpak, Qt, Electron, or legacy X11 apps from overriding your pointer size, add the following to `~/.profile` (replace `32` with your preferred pixel size) and log out/in:
```bash
export XCURSOR_THEME=Jumerly-Bibata-Amber
export XCURSOR_SIZE=32
```

---

## License
* This release authored & designed by **Juma Banda** ([Jumerly](https://github.com/Jumerly); *with the help of* ***Gemini****, an AI model by Google)*.
* Derivative work built on top of [Bibata Cursor](https://github.com/ful1e5/Bibata_Cursor) by **Abdulkaiz Khatri** ([ful1e5](https://github.com/ful1e5)).
* Released freely for everyone under the **GNU General Public License v3.0 (GPL-3.0)**. See the included `LICENSE` file for full terms. You are free to use, share, and modify this theme as long as derivative works remain open-source under GPL-3.0 with attribution.
