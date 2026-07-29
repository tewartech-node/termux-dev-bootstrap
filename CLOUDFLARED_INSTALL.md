# Cloudflare Cloudflared Installation Guide

This document provides instructions for installing Cloudflare's `cloudflared` tool on Debian and Ubuntu systems.

## Quick Install

Run the provided installation script:

```bash
bash install-cloudflared-debian-ubuntu.sh
```

## Manual Installation

If you prefer to install manually, follow these steps:

### 1. Add Cloudflare GPG Key

```bash
sudo mkdir -p --mode=0755 /usr/share/keyrings
curl -fsSL https://pkg.cloudflare.com/cloudflare-public-v2.gpg | sudo tee /usr/share/keyrings/cloudflare-public-v2.gpg >/dev/null
```

### 2. Add Cloudflared Repository

```bash
echo 'deb [signed-by=/usr/share/keyrings/cloudflare-public-v2.gpg] https://pkg.cloudflare.com/cloudflared any main' | sudo tee /etc/apt/sources.list.d/cloudflared.list
```

### 3. Install Cloudflared

```bash
sudo apt-get update && sudo apt-get install cloudflared
```

## Verify Installation

```bash
cloudflared --version
```

## Service Installation

To install cloudflared as a system service:

```bash
sudo cloudflared service install <TOKEN>
```

Replace `<TOKEN>` with your Cloudflare Tunnel token.

## Running Cloudflared Tunnel

To run a cloudflared tunnel with your token:

```bash
cloudflared tunnel run --token <TOKEN>
```

Replace `<TOKEN>` with your Cloudflare Tunnel authentication token.

## Example Token-Based Setup

```bash
# Install as system service
sudo cloudflared service install eyJhIjoiOTk2NzI2Y2Q2YmZlYWE1NGMzY2I3MDgzYWU5M2EwMTIiLCJ0IjoiODZmNjU0YmItYWEyOS00Mzg3LTk4MTUtN2NiOGQyNThiNDcxIiwicyI6IllUaGxZV1JpWlRNdE9EUmpZUzAwTWpFMkxXRTVaV1V0TjJKbE1EVXdNamhpTURnMyJ9

# Or run tunnel directly
cloudflared tunnel run --token eyJhIjoiOTk2NzI2Y2Q2YmZlYWE1NGMzY2I3MDgzYWU5M2EwMTIiLCJ0IjoiODZmNjU0YmItYWEyOS00Mzg3LTk4MTUtN2NiOGQyNThiNDcxIiwicyI6IllUaGxZV1JpWlRNdE9EUmpZUzAwTWpFMkxXRTVaV1V0TjJKbE1EVXdNamhpTURnMyJ9
```

## Managing the Service

```bash
# Check service status
sudo systemctl status cloudflared

# Start the service
sudo systemctl start cloudflared

# Stop the service
sudo systemctl stop cloudflared

# Restart the service
sudo systemctl restart cloudflared

# Enable service on boot
sudo systemctl enable cloudflared

# View service logs
sudo journalctl -u cloudflared -f
```

## Getting Started

For more information on using cloudflared, visit the [Cloudflare documentation](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/).
