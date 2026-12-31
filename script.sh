#!/usr/bin/env bash
set -euo pipefail

echo -e "Updating Pacman\n"
sudo pacman -Syu
echo

echo -e "Updating Yay\n"
yay -Syu
echo

echo -e "Removing Trash\n"
rm -rf "$HOME/.local/share/Trash/"*
echo
