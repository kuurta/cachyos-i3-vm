#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

if ! command -v pacman >/dev/null 2>&1; then
  printf '%s\n' 'This installer expects CachyOS or another Arch-based system.' >&2
  exit 1
fi

sudo pacman -S --needed --noconfirm \
  i3-wm i3status rofi picom kitty feh fastfetch xorg-xsetroot \
  ttf-jetbrains-mono-nerd papirus-icon-theme

mkdir -p "$CONFIG_DIR/i3" "$CONFIG_DIR/i3status" "$CONFIG_DIR/rofi"
cp "$SCRIPT_DIR/config/i3/config" "$CONFIG_DIR/i3/config"
cp "$SCRIPT_DIR/config/i3status/config" "$CONFIG_DIR/i3status/config"
cp "$SCRIPT_DIR/config/rofi/config.rasi" "$CONFIG_DIR/rofi/config.rasi"

printf '%s\n' 'Installed the i3 VM setup. Log out and choose the i3 session.'
