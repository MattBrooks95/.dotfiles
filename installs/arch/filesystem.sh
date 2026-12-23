#!/usr/bin/env bash
pacman -S --needed inotify-tools grub-btrfs snapper
systemctl start grub-btrfsd
systemctl enable grub-btrfsd

# TODO get pacman upgrade pre-and post snapshots working
# verify grub-btrfs works
# configure snapper
