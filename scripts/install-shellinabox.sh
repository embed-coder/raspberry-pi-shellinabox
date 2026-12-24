#!/usr/bin/env bash
# Install Shell In A Box on Raspberry Pi OS and enable its service.
# Usage: sudo bash scripts/install-shellinabox.sh
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
  echo "Please run this script with sudo." >&2
  exit 1
fi

echo "Updating package lists..."
apt-get update

echo "Installing shellinabox..."
DEBIAN_FRONTEND=noninteractive apt-get install -y shellinabox

echo "Enabling and starting the shellinabox service..."
systemctl enable --now shellinabox
systemctl --no-pager --full status shellinabox || true

IP_ADDRESS="$(hostname -I | awk '{print $1}')"
echo
echo "Done. Open https://${IP_ADDRESS}:4200 in your browser."
echo "The certificate is self-signed, so the browser will warn on first visit."
echo "Security: keep this on your local network or behind a VPN."
echo "Never port-forward Shell In A Box to the public internet."
