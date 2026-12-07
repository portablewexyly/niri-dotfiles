#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config/backup_niri_$(date +%Y%m%d_%H%M%S)"
STATE_FILE="$HOME/.config/.niri_dotfiles_last_backup"
CONFIGS=("niri" "waybar" "mako" "fuzzel" "ghostty" "wlogout")

sed -i "s|/home/pbwexyly|$HOME|g" "$DOTFILES_DIR/.config/niri/config.kdl"

mkdir -p "$HOME/.config"
BACKED_UP=false

for dir in "${CONFIGS[@]}"; do
    TARGET="$HOME/.config/$dir"
    if [ -L "$TARGET" ]; then
        rm "$TARGET"
    elif [ -e "$TARGET" ]; then
        mkdir -p "$BACKUP_DIR"
        mv "$TARGET" "$BACKUP_DIR/"
        BACKED_UP=true
        echo "Backed up $dir to $BACKUP_DIR/"
    fi
    ln -s "$DOTFILES_DIR/.config/$dir" "$TARGET"
    echo "Linked $dir"
done

if [ "$BACKED_UP" = true ]; then
    echo "$BACKUP_DIR" > "$STATE_FILE"
fi

echo "Installation complete! Please restart your Niri session."
