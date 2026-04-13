#!/bin/sh
# Wrapper for kea-dhcp4 — ensures runtime directories exist before starting.
set -e

mkdir -p /tmp/kea
export KEA_LOCKFILE_DIR="/tmp/kea"

exec "$SNAP/usr/sbin/kea-dhcp4" -c "$SNAP_COMMON/etc/kea/kea-dhcp4.conf" "$@"
