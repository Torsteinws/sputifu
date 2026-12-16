#!/usr/bin/env bash
set -euo pipefail

if [[ "$(hostname)" != "sputifu" ]]; then
    echo "ERROR: hostname is not sputifu"
    exit 1
fi

rm /usr/local/bin/zellij
