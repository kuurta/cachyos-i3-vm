# CachyOS i3 VM setup

This is a lightweight, dark i3 setup inspired by the supplied screenshots. It is intended to run inside a virtual machine, so it does not repartition or replace Windows.

## Recommended VM settings

- Guest OS: Arch Linux 64-bit
- Memory: 1536 MB (1024 MB minimum)
- CPUs: 2 virtual CPUs
- Disk: 20 GB dynamically allocated
- Video memory: 128 MB, 3D acceleration optional
- Network: NAT

Install CachyOS from its official ISO, choose the i3 desktop/window-manager option, and create a normal user. During installation, use the VM's virtual disk only.

After the first login, copy this folder into the VM and run:

```bash
chmod +x install.sh
./install.sh
```

Log out and select the i3 session if the display manager asks. The default shortcuts are:

- `Super + Enter`: terminal
- `Super + Space`: application launcher
- `Super + Shift + Q`: close the focused window
- `Super + Shift + R`: reload i3
- `Super + 1..9`: switch workspaces

The setup deliberately uses lightweight components: i3, i3status, rofi, picom, kitty, feh, and fastfetch. Replace `wallpaper.jpg` in `~/.config/i3/` with any image you want; the config falls back to a dark background if it is absent.

## No-install alternative

If you do not want a VM, write the CachyOS ISO to a spare USB and boot from it using the one-time boot menu. Choose the live session and do not run the installer. This changes neither the Windows partition nor the Windows boot configuration, but the VM is safer for persistent customization.

## GitHub

This folder is ready to commit as a repository. Uploading it requires a GitHub repository URL or an authenticated GitHub connection; no credentials are stored in this bundle.
