# Monochrome Niri Dotfiles

Lightweight desktop configuration built around the **Niri** Wayland compositor (configured on NixOS, fully compatible with any Linux distribution).
![Desktop Preview](preview.png)
## Stack
* **WM:** Niri
* **Bar:** Waybar
* **Launcher:** Fuzzel
* **Notifications:** Mako
* **Terminal:** Ghostty
* **Power Menu:** wlogout
* **Wallpaper:** swaybg
* **Explorer:** Nautilus

## Installation

### 1. Install Dependencies
Make sure the following packages and **JetBrainsMono Nerd Font** are installed on your system:
* `niri`, `waybar`, `mako`, `fuzzel`, `ghostty`, `swaybg`, `wlogout`, `wl-clipboard`, `cliphist`, `wireplumber`, `nautilus`. (Ghostty and nautilus are optional. But if you have thunar and foot as example then you have need to change config.)

* **Arch Linux:**
  ```bash
  sudo pacman -S niri waybar mako fuzzel swaybg wlogout wl-clipboard cliphist wireplumber ttf-jetbrains-mono-nerd
  ```
* **NixOS:** add the listed packages to `environment.systemPackages`.
* **Optinonal:**
  ```bash
  sudo pacman -S ghostty thunar
  ```

### 2. Apply Configs
```bash
git clone https://github.com/portablewexyly/niri-dotfiles ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```
*(The script will automatically back up your existing configs and create symlinks in `~/.config/`).*

## Credits
Reworked and adapted from [Low-Spec-Niri-Dotfiles](https://github.com/okyashgajjar/Low-Spec-Niri-Dotfiles) by **okyashgajjar** — stripped dynamic theme generation (`matugen`) in favor of a static color palette, cleaned up extra scripts, and simplified the structure. Any keymaps are desribed in [Low-Spec-Niri-Dotfiles](https://github.com/okyashgajjar/Low-Spec-Niri-Dotfiles).
