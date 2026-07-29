#!/bin/bash
# Cloudflare Cloudflared Installation Script for Debian/Ubuntu
# This script installs cloudflared on Debian or Ubuntu systems

set -e

echo "Installing Cloudflare cloudflared on Debian/Ubuntu..."

# Add Cloudflare GPG key
echo "Adding Cloudflare GPG key..."
sudo mkdir -p --mode=0755 /usr/share/keyrings
curl -fsSL https://pkg.cloudflare.com/cloudflare-public-v2.gpg | sudo tee /usr/share/keyrings/cloudflare-public-v2.gpg >/dev/null

# Add cloudflared repository to apt sources
echo "Adding cloudflared repository..."
echo 'deb [signed-by=/usr/share/keyrings/cloudflare-public-v2.gpg] https://pkg.cloudflare.com/cloudflared any main' | sudo tee /etc/apt/sources.list.d/cloudflared.list

# Update package lists and install cloudflared
echo "Updating package lists and installing cloudflared..."
sudo apt-get update && sudo apt-get install -y cloudflared

echo "Cloudflared installation completed successfully!"
echo "You can now use cloudflared with: cloudflared --version"
