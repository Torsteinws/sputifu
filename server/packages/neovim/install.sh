#!/usr/bin/env bash
set -euo pipefail

if [[ "$(hostname)" != "sputifu" ]]; then
    echo "ERROR: hostname is not sputifu"
    exit 1
fi

cd /tmp

wget https://github.com/neovim/neovim/releases/latest/download/nvim-linux-arm64.appimage
chmod +x nvim-linux-arm64.appimage
cp ./nvim-linux-arm64.appimage /usr/local/bin/nvim --force --verbose
