#!/usr/bin/env bash
sudo pacman -S --needed pipewire-alsa pipewire-audio pipewire-pulse pipewire wireplumber sof-firmware pavucontrol
systemctl --user enable wireplumber.service
systemctl --user start wireplumber.service
systemctl --user enable pipewire.service
systemctl --user start pipewire.service
