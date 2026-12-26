#!/bin/sh
set -eu

if ! command -v apt-get >/dev/null 2>&1; then
    echo "This feature requires a Debian or Ubuntu image with apt-get." >&2
    exit 1
fi

apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    bubblewrap iproute2 iptables slirp4netns util-linux
rm -rf /var/lib/apt/lists/*
