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

## Keybinds

### Launchers & System
| Keybind | Action |
| :--- | :--- |
| `Mod+Return` / `Mod+T` | Terminal (ghostty / any other) |
| `Mod+E` | File Manager (nautilus / any other) |
| `Mod+Space` | App Launcher (fuzzel) |
| `Mod+O` / `Mod+Tab` | Toggle Overview |
| `Mod+Shift+Slash` | Show Hotkey Overlay |

### Rice (theming)
| Keybind | Action |
| :--- | :--- |
| `Mod+Shift+E` | Quit niri |

### Window Management
| Keybind | Action |
| :--- | :--- |
| `Mod+Q` | Close Window |
| `Mod+F` | Maximize Column |
| `Mod+Shift+F` | Fullscreen |
| `Mod+Shift+T` | Toggle Floating |
| `Mod+W` | Toggle Tabbed Column |
| `Mod+H/J/K/L` / Arrows | Focus Column / Window |
| `Mod+Shift+H/J/K/L` | Move Column / Window |
| `Mod+[` / `Mod+]` | Consume / Expel Window |
| `Mod+.` | Expel Window from Column |
| `Mod+R` | Switch Preset Column Width |
| `Mod+Shift+R` | Switch Preset Window Height |
| `Mod+Ctrl+R` | Reset Window Height |
| `Mod+Ctrl+F` | Expand Column to Width |
| `Mod+Ctrl+C` | Center Visible Columns |
| `Mod+Minus` / `Mod+Equal` | Column Width −/+ 10% |
| `Mod+Shift+Minus` / `Mod+Equal` | Window Height −/+ 10% |

### Workspaces
| Keybind | Action |
| :--- | :--- |
| `Mod+1..9` | Focus Workspace 1–9 |
| `Mod+Shift+1..9` | Move Column to Workspace |
| `Mod+U` / `Mod+I` | Focus Workspace Down/Up |
| `Mod+Shift+U` / `Mod+Shift+I` | Move Workspace Down/Up |
| `Mod+Ctrl+U` / `Mod+Ctrl+I` | Move Column to Workspace Down/Up |
| `Mod+Home` / `Mod+End` | Focus First/Last Column |

### Monitors & Audio
| Keybind | Action |
| :--- | :--- |
| `Mod+Shift+P` | Power Off Monitors |

### Screenshots
| Keybind | Action |
| :--- | :--- |
| `Print` | Screenshot |
| `Ctrl+Print` | Screenshot Screen |
| `Alt+Print` | Screenshot Window |

Full list in [`config/niri/config.kdl`](config/niri/config.kdl) (press `Mod+Shift+Slash` in-session).

## Credits
Reworked and adapted from [Low-Spec-Niri-Dotfiles](https://github.com/okyashgajjar/Low-Spec-Niri-Dotfiles) by **okyashgajjar** — stripped dynamic theme generation (`matugen`) in favor of a static color palette, cleaned up extra scripts, and simplified the structure.
