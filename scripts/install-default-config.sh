#!/bin/sh
# Utility script to install/reset default Kea configuration files.
# Usage: kea.install-default-config [--force]
#
# Without --force, only missing configuration files are created.
# With --force, all configuration files are overwritten with defaults.

set -e

CONFIG_DIR="${SNAP_COMMON:-/var/snap/dhcp-kea/common}/etc/kea"
DEFAULTS_DIR="${SNAP:-/snap/dhcp-kea/current}/default-config"

FORCE=0
if [ "$1" = "--force" ]; then
    FORCE=1
fi

mkdir -p "$CONFIG_DIR"

for conf in kea-dhcp4.conf kea-dhcp6.conf kea-ctrl-agent.conf kea-dhcp-ddns.conf; do
    if [ "$FORCE" = "1" ] || [ ! -f "$CONFIG_DIR/$conf" ]; then
        cp "$DEFAULTS_DIR/$conf" "$CONFIG_DIR/$conf"
        echo "Installed: $CONFIG_DIR/$conf"
    else
        echo "Skipped (exists): $CONFIG_DIR/$conf"
    fi
done
