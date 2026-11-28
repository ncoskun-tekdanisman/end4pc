#!/usr/bin/env bash
# Kişisel ayarları ~/.config ile bu repo arasında eşitler.
#   ./sync.sh save    ~/.config -> repo   (değişiklikleri repoya al)
#   ./sync.sh apply   repo -> ~/.config   (eski dosyaları .bak olarak yedekler)
#   ./sync.sh diff    farkları göster
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

FILES=(
    hypr/hyprland.lua
    hypr/monitors.lua
    hypr/hyprland/general.lua
    hypr/hyprland/variables.lua
    hypr/hyprland/execs.conf
    hypr/hyprland/shellOverrides/main.lua
    illogical-impulse/config.json
    illogical-impulse/wallpaper_order.json
    illogical-impulse/heart-mask.svg
)

case "${1:-}" in
    save)
        for f in "${FILES[@]}"; do
            [[ -f "$CONFIG_DIR/$f" ]] || { echo "atlandı (yok): $f"; continue; }
            mkdir -p "$REPO_DIR/$(dirname "$f")"
            cp -p "$CONFIG_DIR/$f" "$REPO_DIR/$f"
        done
        echo "Kaydedildi. Değişiklikler için: git -C \"$REPO_DIR\" status"
        ;;
    apply)
        for f in "${FILES[@]}"; do
            [[ -f "$REPO_DIR/$f" ]] || continue
            if [[ -f "$CONFIG_DIR/$f" ]] && ! cmp -s "$REPO_DIR/$f" "$CONFIG_DIR/$f"; then
                cp -p "$CONFIG_DIR/$f" "$CONFIG_DIR/$f.bak"
            fi
            mkdir -p "$CONFIG_DIR/$(dirname "$f")"
            cp -p "$REPO_DIR/$f" "$CONFIG_DIR/$f"
        done
        echo "Uygulandı."
        ;;
    diff)
        for f in "${FILES[@]}"; do
            diff -u --label "repo/$f" --label "config/$f" \
                "$REPO_DIR/$f" "$CONFIG_DIR/$f" 2>/dev/null || true
        done
        ;;
    *)
        echo "Kullanım: $0 {save|apply|diff}" >&2
        exit 1
        ;;
esac
