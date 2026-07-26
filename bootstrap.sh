#!/usr/bin/env bash
# termux-dev-bootstrap
# Sets up a proot-distro Ubuntu dev environment on Android/Termux:
# git, gh, node, npm, wrangler, and a quick-entry alias.
#
# Usage (from plain Termux):
#   curl -fsSL https://raw.githubusercontent.com/<you>/termux-dev-bootstrap/main/bootstrap.sh | bash
#
# Safe to re-run. Every step checks before it acts.

set -euo pipefail

BOLD='\033[1m'; DIM='\033[2m'; RESET='\033[0m'
say() { printf "${BOLD}==>${RESET} %s\n" "$1"; }
note() { printf "${DIM}    %s${RESET}\n" "$1"; }

say "Termux packages"
pkg update -y
pkg install -y proot-distro git

say "Ubuntu container"
if proot-distro list 2>/dev/null | grep -q "ubuntu.*installed"; then
  note "already installed, skipping"
else
  proot-distro install ubuntu
fi

say "Toolchain inside Ubuntu (git, gh, node, npm, wrangler)"
proot-distro login ubuntu -- bash -lc '
  set -e
  apt update -qq && apt upgrade -y -qq
  apt install -y -qq curl git gh nodejs npm build-essential ca-certificates
  npm install -g wrangler --silent
  echo "    node:      $(node -v)"
  echo "    npm:       $(npm -v)"
  echo "    wrangler:  $(wrangler --version 2>/dev/null | head -1 || echo installed)"
  echo "    gh:        $(gh --version | head -1)"
'

say "Quick-entry alias"
ALIAS_LINE="alias ubu='proot-distro login ubuntu'"
if grep -qxF "$ALIAS_LINE" ~/.bashrc 2>/dev/null; then
  note "alias 'ubu' already set"
else
  echo "$ALIAS_LINE" >> ~/.bashrc
  note "added: ubu -> proot-distro login ubuntu"
fi

say "Done"
cat <<'EOF'

    Next steps, run inside Ubuntu:

        ubu                     # enter the container
        gh auth login           # authenticate GitHub CLI
        wrangler login          # authenticate Cloudflare
        git clone <your-repo>   # pull your project

    Reload this shell (or restart Termux) for the 'ubu' alias to take effect.

EOF
