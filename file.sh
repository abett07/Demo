#!/bin/bash

set -e

echo "== Installing Hyprland PRO desktop stack =="

sudo pacman -S --noconfirm \
hyprland xdg-desktop-portal xdg-desktop-portal-hyprland \
waybar wofi kitty \
polkit-gnome \
wl-clipboard cliphist \
grim slurp \
hyprpaper hyprlock \
mako \
pipewire wireplumber pipewire-pulse \
pavucontrol \
networkmanager network-manager-applet \
ttf-font-awesome noto-fonts \
git base-devel

echo "== Enabling services =="

systemctl --user enable pipewire pipewire-pulse wireplumber
systemctl --user start pipewire pipewire-pulse wireplumber

echo "== Creating Hyprland config =="

mkdir -p ~/.config/hypr ~/.config/mako

cat > ~/.config/hypr/hyprland.conf << 'EOF'
exec-once = waybar
exec-once = mako
exec-once = /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1
exec-once = hyprpaper
exec-once = nm-applet

input {
  kb_layout = us
}

general {
  gaps_in = 5
  gaps_out = 10
  border_size = 2
}

bind = SUPER, D, exec, wofi --show drun
bind = SUPER, RETURN, exec, kitty
bind = SUPER, L, exec, hyprlock

# clipboard history
bind = SUPER, V, exec, cliphist list | wofi --dmenu | cliphist decode | wl-copy
EOF

cat > ~/.config/mako/config << EOF
default-timeout=4000
EOF

echo "== DONE =="
echo "Reboot recommended"