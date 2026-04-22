# Astro A20 Linux Fix (USB Dongle)

Fix to get the **Astro A20 Gen 2** (USB dongle, `idProduct 0042`) working on Linux.

Tested on **Bazzite** (Fedora-based, kernel 6.16, PipeWire), but should work on any distro with `systemd` and `snd_usb_audio`.

---

## The Problem

The Astro A20 dongle (`9886:0042`) only exposes `Vendor Specific Class` interfaces instead of the standard `USB Audio Class (1)`. The `snd_usb_audio` kernel module loads too early at boot and grabs the dongle before it can switch to PC mode, preventing audio recognition.

```
# lsusb -v output when the problem occurs:
bInterfaceClass   255 Vendor Specific Class  ← should be 1 (Audio)
```

---

## The Solution

1. **Permanently blacklist** `snd_usb_audio` at boot
2. **Manually load** the module after switching the dongle to PC mode

---

## Installation

### 1. Blacklist the USB audio module

```bash
echo "blacklist snd_usb_audio" | sudo tee /etc/modprobe.d/astro-a20.conf
```

### 2. Install the connect script

```bash
sudo cp astro-connect.sh /usr/local/bin/astro-connect.sh
sudo chmod +x /usr/local/bin/astro-connect.sh
```

### 3. Allow sudo without password (optional but convenient)

```bash
sudo visudo -f /etc/sudoers.d/astro-modprobe
```

Add this line, replacing `yourusername` with your actual username:

```
yourusername ALL=(ALL) NOPASSWD: /usr/local/bin/astro-connect.sh
```

### 4. GNOME launcher shortcut (optional)

```bash
cp astro-a20.desktop ~/.local/share/applications/
chmod +x ~/.local/share/applications/astro-a20.desktop
```

### 5. Reboot

```bash
sudo reboot
```

Or use the provided install script to do all of the above automatically:

```bash
chmod +x install.sh && ./install.sh
sudo reboot
```

---

## Usage

1. Plug in the dongle (it starts in Xbox/PS mode — green light)
2. Press the button on the dongle until the light turns **WHITE (PC mode)**
3. Run the script:

```bash
sudo astro-connect.sh
```

Or search for **"Astro A20 Connect"** in the GNOME app launcher and press Enter when prompted.

---

## Why doesn't a simple module reload work?

Running `modprobe -r snd_usb_audio && modprobe snd_usb_audio` **is not enough** because the dongle resets to console mode every time it is reconnected. Only blacklisting the module at boot ensures it is not already loaded when the dongle is plugged in, leaving it free to receive the manual PC mode switch before being grabbed by the kernel.

---

## Tested Devices

| Device | idVendor | idProduct | Kernel | Distro | Status |
|--------|----------|-----------|--------|--------|--------|
| Astro A20 Gen 2 | 9886 | 0042 | 6.16 | Bazzite (Fedora 42) | ✅ Working |

If you have tested this on other distros or kernels, feel free to open a PR or an Issue!

---

## Notes

- The blacklist disables `snd_usb_audio` globally. If you have other USB audio devices, you will need to load the module manually for those as well, or adapt the script accordingly.
- Logitech/Astro does not officially support Linux for any of its gaming headsets.
- Firmware updates via Astro Command Center are not available for this model on any platform — the legacy ACC does not work on Mac and is no longer available on the Windows Store.
