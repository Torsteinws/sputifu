#!/usr/bin/env bash
set -euo pipefail

if [[ "$(hostname)" != "sputifu" ]]; then
    echo "ERROR: hostname is not sputifu"
    exit 1
fi

SCRIPT_DIR=$(dirname "$(readlink -f "$0")")
REPO_ROOT_MIRROR="$SCRIPT_DIR/../root"

# Download navidrome plugins
"$SCRIPT_DIR"/download-plugins.sh

# TODO: This feels a bit dirty. We should look for a better solution. Perhaps rsync is a better fit?
cp --recursive --verbose "$REPO_ROOT_MIRROR"/* /

chown navidrome:navidrome /opt/navidrome/navidrome.toml
chown navidrome:navidrome /home/navidrome/.config/containers/systemd/navidrome.container
chown --recursive navidrome:navidrome /opt/navidrome/data/plugins
