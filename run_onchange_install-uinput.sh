#!/bin/sh
# Handy (HandyKeys) needs /dev/uinput writable by the input group.
set -eu
echo 'KERNEL=="uinput", GROUP="input", MODE="0660"' | sudo tee /etc/udev/rules.d/99-uinput.rules >/dev/null
echo uinput | sudo tee /etc/modules-load.d/uinput.conf >/dev/null
sudo modprobe uinput
sudo udevadm control --reload
sudo udevadm trigger --name-match=uinput
