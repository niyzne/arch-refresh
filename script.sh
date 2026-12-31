#!/usr/bin/env bash
set -euo pipefail

echo -e "Updating Pacman\n"
sudo pacman -Syu
echo

if command -v yay &> /dev/null; then
    echo -e "Updating Yay\n"
    yay -Syu
    echo
else
    echo "yay is not installed. Skipped."
fi

echo -e "Removing Trash\n"
rm -rf "$HOME/.local/share/Trash/"*
echo
