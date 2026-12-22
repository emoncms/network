#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/wifi-tweaks.conf"
DEST="/etc/NetworkManager/conf.d/wifi-tweaks.conf"

if [[ $EUID -ne 0 ]]; then
	echo "This script must be run as root"
	echo "Try \"sudo $0\""
	exit 1
fi

if [[ ! -f "$SRC" ]]; then
	echo "Error: $SRC not found" >&2
	exit 1
fi

echo "-- install $DEST"
install -D -m 644 "$SRC" "$DEST"

if command -v nmcli >/dev/null 2>&1 && systemctl is-active --quiet NetworkManager; then
	echo "-- reload NetworkManager configuration"
	nmcli general reload conf
	echo "Done. Note: wifi.powersave takes effect on next Wi-Fi reconnect or reboot."
else
	echo "Done. Restart or reload NetworkManager to apply."
fi
