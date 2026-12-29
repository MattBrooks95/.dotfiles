#!/usr/bin/env bash
sudo pacman -S --needed hyprland waybar wpaperd wofi polkit wl-clipboard\
	sddm qt6-virtualkeyboard
sudo systemctl enable sddm.service
