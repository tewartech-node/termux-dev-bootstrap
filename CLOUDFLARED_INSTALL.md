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

## Getting Started

For more information on using cloudflared, visit the [Cloudflare documentation](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/).
