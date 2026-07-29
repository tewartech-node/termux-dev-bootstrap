#!/bin/bash
# Cloudflare Cloudflared Service Setup Script
# Sets up cloudflared as a system service with tunnel

set -e

if [ -z "$1" ]; then
    echo "Error: Cloudflare Tunnel token is required"
    echo "Usage: $0 <CLOUDFLARE_TOKEN>"
    exit 1
fi

CLOUDFLARE_TOKEN="$1"

echo "Setting up Cloudflare cloudflared service..."
echo "Installing cloudflared as system service..."

sudo cloudflared service install "$CLOUDFLARE_TOKEN"

echo "Service installed successfully!"
echo ""
echo "Service status:"
sudo systemctl status cloudflared

echo ""
echo "To start the service:"
echo "  sudo systemctl start cloudflared"
echo ""
echo "To enable service on boot:"
echo "  sudo systemctl enable cloudflared"
echo ""
echo "To view logs:"
echo "  sudo journalctl -u cloudflared -f"
