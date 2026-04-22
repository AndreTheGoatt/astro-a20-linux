#!/bin/bash
# astro-connect.sh
# Loads snd_usb_audio for the Astro A20 Gen 2 headset (dongle 9886:0042)
# Make sure the dongle is in PC mode (WHITE light) before pressing Enter

echo "================================================"
echo "  Astro A20 - PC Mode Connect"
echo "================================================"
echo ""
echo "1. Plug in the dongle if not already connected"
echo "2. Press the button on the dongle until the light turns WHITE (PC mode)"
echo "3. Press ENTER to load the audio module"
echo ""
read -p "Press ENTER when the dongle is in PC mode (white light)..."

modprobe snd_usb_audio

echo ""
echo "Module loaded. Checking if headset is recognized:"
aplay -l | grep -i astro || echo "(Astro A20 not found in aplay -l, try again)"
