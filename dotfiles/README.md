# dotfiles

Shell dışındaki kişisel ayarlar. Klasör yapısı `~/.config` ile aynı.

| Dosya | İçerik |
|---|---|
| `hypr/hyprland.lua` | Klavye (us/tr, Win+Space ile geçiş), fare ve touchpad ayarları |
| `hypr/hyprland/general.lua` | Çift monitör (eDP-1 + HDMI-A-1); 1-5. çalışma alanları laptopta, 6-10. HDMI'da |
| `hypr/hyprland/variables.lua` | Hyprland'ın `end4-pC` shell'ini başlatması |
| `hypr/hyprland/execs.conf` | Fedora için polkit agent |
| `hypr/hyprland/shellOverrides/main.lua` | Ayarlar uygulamasından yapılan Hyprland ayarları (shell yönetir) |
| `hypr/monitors.lua` | Monitör bit derinliği |
| `illogical-impulse/config.json` | Shell ayarları (bar, widget'lar, tema vb.) |
| `illogical-impulse/wallpaper_order.json` | Duvar kağıdı sırası |
| `illogical-impulse/heart-mask.svg` | Kalp maskesi |

## Kullanım

```bash
./dotfiles/sync.sh save    # ~/.config'deki güncel hali repoya al
./dotfiles/sync.sh diff    # repo ile sistem arasındaki farklar
./dotfiles/sync.sh apply   # repodakini sisteme uygula (eskiler .bak olur)
```
