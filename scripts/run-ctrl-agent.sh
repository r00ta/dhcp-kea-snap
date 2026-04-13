#!/bin/sh
# Wrapper for kea-ctrl-agent — ensures runtime directories exist before starting.
set -e

mkdir -p /tmp/kea
export KEA_LOCKFILE_DIR="/tmp/kea"

exec "$SNAP/usr/sbin/kea-ctrl-agent" -c "$SNAP_COMMON/etc/kea/kea-ctrl-agent.conf" "$@"
