#!/bin/bash

# Ensure the script stops if any command fails
set -e

echo "Starting your Debian Trixie workstation installation..."

# 1. Update the system repositories
sudo apt update && sudo apt upgrade -y

# 2. Install Display Server and Login Manager
# This allows the GUI to actually start.
sudo apt install -y xorg lightdm lightdm-gtk-greeter

# 3. Install your Core Applications
# Using rxvt-unicode as it is the most stable 'rxvt' variant on Debian.
sudo apt install -y \
    i3 \
    vim \
    pcmanfm gvfs \
    ranger \
    rxvt-unicode \
    axel \
    fastfetch \
    firefox-esr \
    vlc \
    chromium \
    rofi

# 4. Install "The Glue" (Utilities to make i3 usable)
# nitrogen: wallpaper | picom: compositor | lxappearance: theme switcher
sudo apt install -y \
    nitrogen \
    picom \
    lxappearance \
    pipewire-audio \
    pavucontrol \
    fonts-noto-core \
    fonts-font-awesome

# 5. Enable the Login Manager
sudo systemctl enable lightdm

# 6. Housekeeping
sudo apt autoremove -y

echo "--------------------------------------------------------"
echo "Done! You can now reboot into your new i3 environment."
echo "Your terminal is 'urxvt' and your editor is 'vim'."
echo "--------------------------------------------------------"
