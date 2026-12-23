#!/usr/bin/env bash
pacman -S --needed inotify-tools grub-btrfs snapper snap-pac
# TODO check if these aren't already started or enabled so the script is idempotent
systemctl start grub-btrfsd
systemctl enable grub-btrfsd

# TODO get pacman upgrade pre-and post snapshots working
# verify grub-btrfs works
# configure snapper
echo "You need to set up snapper configurations"
# sudo snapper -c root create-config /boot
# sudo snapper -c home create-config /home/motoko
