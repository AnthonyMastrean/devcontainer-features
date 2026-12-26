#!/bin/sh
set -eu

bwrap --version
slirp4netns --version
unshare --version
nsenter --version
ip -Version
unshare --help | grep -q -- '--map-current-user'
unshare --help | grep -q -- '--keep-caps'
for command in iptables ip6tables iptables-restore ip6tables-restore; do
    command -v "$command"
done
