#!/usr/bin/env bash
sudo pacman -S --needed hyprland waybar wpaperd wofi polkit wl-clipboard\
	sddm qt6-virtualkeyboard
sudo systemctl enable sddm.service
echo "you'll need to enable and start the waybar service with --user"
