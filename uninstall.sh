#!/usr/bin/env bash
set -e

STATE_FILE="$HOME/.config/.niri_dotfiles_last_backup"
CONFIGS=("niri" "waybar" "mako" "fuzzel" "ghostty" "wlogout")

for dir in "${CONFIGS[@]}"; do
    TARGET="$HOME/.config/$dir"
    if [ -L "$TARGET" ]; then
        rm "$TARGET"
        echo "Removed symlink for $dir"
    fi
done

if [ -f "$STATE_FILE" ]; then
    BACKUP_DIR=$(cat "$STATE_FILE")
    if [ -d "$BACKUP_DIR" ]; then
        for item in "$BACKUP_DIR"/*; do
            [ -e "$item" ] || continue
            mv "$item" "$HOME/.config/"
            echo "Restored $(basename "$item") from backup"
        done
        rmdir "$BACKUP_DIR" 2>/dev/null || true
    fi
    rm -f "$STATE_FILE"
fi

echo "Uninstallation complete! Previous configs restored."
