#!/bin/bash
# install.sh - Installs the Astro A20 Gen 2 Linux fix

set -e

echo "=== Astro A20 Linux Fix - Installer ==="
echo ""

# Blacklist
echo "[1/4] Blacklisting snd_usb_audio..."
sudo cp etc/modprobe.d/astro-a20.conf /etc/modprobe.d/astro-a20.conf
echo "      OK"

# Script
echo "[2/4] Installing astro-connect.sh..."
sudo cp astro-connect.sh /usr/local/bin/astro-connect.sh
sudo chmod +x /usr/local/bin/astro-connect.sh
echo "      OK"

# Sudoers
echo "[3/4] Configuring passwordless sudo for the script..."
CURRENT_USER=$(whoami)
echo "$CURRENT_USER ALL=(ALL) NOPASSWD: /usr/local/bin/astro-connect.sh" | sudo tee /etc/sudoers.d/astro-modprobe > /dev/null
echo "      OK"

# Desktop entry
echo "[4/4] Installing GNOME launcher shortcut..."
cp astro-a20.desktop ~/.local/share/applications/
chmod +x ~/.local/share/applications/astro-a20.desktop
echo "      OK"

echo ""
echo "=== Installation complete! ==="
echo ""
echo "Reboot to apply the blacklist:"
echo "  sudo reboot"
echo ""
echo "After rebooting, use:"
echo "  sudo astro-connect.sh"
echo "or search for 'Astro A20 Connect' in the GNOME launcher."
