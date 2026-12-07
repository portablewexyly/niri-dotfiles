# Minimal Niri Dotfiles

Lightweight and minimal desktop configuration built around the **Niri** Wayland compositor (configured on NixOS, fully compatible with any Linux distribution).

## Stack
* **WM:** Niri
* **Bar:** Waybar (PILL layout)
* **Launcher:** Fuzzel
* **Notifications:** Mako
* **Terminal:** Ghostty
* **Power Menu:** wlogout
* **Wallpaper:** swaybg

## Installation

### 1. Install Dependencies
Make sure the following packages and **JetBrainsMono Nerd Font** are installed on your system:
* `niri`, `waybar`, `mako`, `fuzzel`, `ghostty`, `swaybg`, `wlogout`, `wl-clipboard`, `cliphist`, `wireplumber`

* **Arch Linux:**
  ```bash
  sudo pacman -S niri waybar mako fuzzel ghostty swaybg wlogout wl-clipboard cliphist wireplumber ttf-jetbrains-mono-nerd
  ```
* **NixOS:** add the listed packages to `environment.systemPackages` (an example configuration can be found in the `nixos/` directory).

### 2. Apply Configs
```bash
git clone https://github.com ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```
*(The script will automatically back up your existing configs and create symlinks in `~/.config/`).*

## Credits
Reworked and adapted from [Low-Spec-Niri-Dotfiles](https://github.com) by **okyashgajjar** — stripped dynamic theme generation (`matugen`) in favor of a static color palette, cleaned up extra scripts, and simplified the structure.
