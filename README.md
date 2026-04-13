# Kea DHCP Server — Snap Package

A [Snap](https://snapcraft.io/) package for the [ISC Kea](https://www.isc.org/kea/) DHCP server (v2.4.1).

## Installation

```bash
# Install from a locally-built snap
sudo snap install dhcp-kea_2.4.1_amd64.snap --dangerous

# Connect required interface for raw DHCP sockets
sudo snap connect dhcp-kea:network-control
```

## Services

| Service          | Daemon          | Default state |
|------------------|-----------------|---------------|
| `dhcp-kea.dhcp4`      | kea-dhcp4       | disabled      |
| `dhcp-kea.dhcp6`      | kea-dhcp6       | disabled      |
| `dhcp-kea.ctrl-agent` | kea-ctrl-agent  | disabled      |
| `dhcp-kea.ddns`       | kea-dhcp-ddns   | disabled      |

Enable and start a service:

```bash
sudo snap start --enable dhcp-kea.dhcp4
```

View logs:

```bash
sudo snap logs dhcp-kea.dhcp4
sudo snap logs dhcp-kea.dhcp4 -f   # follow mode
```

Stop or disable a service:

```bash
sudo snap stop --disable dhcp-kea.dhcp6
```

## Configuration

Configuration files are stored in **`/var/snap/dhcp-kea/common/etc/kea/`** and are fully editable. Default configuration files are seeded on first install and preserved across snap refreshes.

| File | Purpose |
|------|---------|
| `kea-dhcp4.conf` | DHCPv4 server configuration |
| `kea-dhcp6.conf` | DHCPv6 server configuration |
| `kea-ctrl-agent.conf` | REST API control agent |
| `kea-dhcp-ddns.conf` | Dynamic DNS updates |

### Editing Configuration

```bash
# Edit the DHCPv4 configuration
sudo vi /var/snap/dhcp-kea/common/etc/kea/kea-dhcp4.conf

# Restart to apply changes
sudo snap restart dhcp-kea.dhcp4
```

### Example: Minimal DHCPv4 Setup

Edit `/var/snap/dhcp-kea/common/etc/kea/kea-dhcp4.conf` and configure an interface and subnet:

```json
{
"Dhcp4": {
    "interfaces-config": {
        "interfaces": [ "eth0" ]
    },
    "lease-database": {
        "type": "memfile",
        "lfc-interval": 3600
    },
    "subnet4": [
        {
            "id": 1,
            "subnet": "192.168.1.0/24",
            "pools": [ { "pool": "192.168.1.100 - 192.168.1.200" } ],
            "option-data": [
                { "name": "routers", "data": "192.168.1.1" },
                { "name": "domain-name-servers", "data": "8.8.8.8, 8.8.4.4" }
            ]
        }
    ]
}
}
```

### Resetting Configuration to Defaults

```bash
# Reset all config files to snap defaults
sudo dhcp-kea.install-default-config --force

# Restart services
sudo snap restart dhcp-kea.dhcp4
```

## Data Paths

| Path | Purpose |
|------|---------|
| `/var/snap/dhcp-kea/common/etc/kea/` | Configuration files |
| `/var/snap/dhcp-kea/common/var/lib/kea/` | Lease databases (CSV) |
| `/var/snap/dhcp-kea/common/var/log/kea/` | Log files (when file logging is configured) |
| `/tmp/kea/` (snap-private) | Runtime sockets, PID and lock files |

## Utilities

```bash
# Database administration
sudo dhcp-kea.admin ...

# REST API shell client
sudo dhcp-kea.shell ...

# DHCP performance testing
sudo dhcp-kea.perfdhcp ...

# Lease file cleanup
sudo dhcp-kea.lfc ...
```

## Hook Libraries

Kea hook libraries are available at:

```
/snap/dhcp-kea/current/usr/lib/x86_64-linux-gnu/kea/hooks/
```

Reference them in your configuration using the full snap path:

```json
"hooks-libraries": [
    {
        "library": "/snap/dhcp-kea/current/usr/lib/x86_64-linux-gnu/kea/hooks/libdhcp_lease_cmds.so"
    }
]
```

## Building

```bash
cd kea-snap
snapcraft
```

Requires [snapcraft](https://snapcraft.io/docs/snapcraft-overview) and an LXD or Multipass build environment.

## Snap Interfaces

| Interface | Purpose |
|-----------|---------|
| `network` | Outbound network access |
| `network-bind` | Listen on network ports |
| `network-control` | Raw socket access (required for DHCP) |

Connect manually after install:

```bash
sudo snap connect dhcp-kea:network-control
```

## License

The Kea DHCP server is licensed under the [MPL 2.0](https://www.mozilla.org/en-US/MPL/2.0/).
