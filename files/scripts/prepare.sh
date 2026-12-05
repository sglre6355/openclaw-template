#!/bin/sh
set -eu

# The volume holds the home directory and the Nix store side by side.
mkdir -p /volume/home /volume/nix
chown 1000:1000 /volume/home /volume/nix

# OpenClaw refuses state directories that other users can write to.
mkdir -p /volume/home/.openclaw
chown 1000:1000 /volume/home/.openclaw
chmod 0700 /volume/home/.openclaw

# OpenClaw refuses a temp directory under a world-writable ancestor without the sticky bit.
mkdir -p /tmp-volume/gateway-tmp
chmod 1777 /tmp-volume/gateway-tmp

# ssh refuses keys that other users can read.
install -o 1000 -g 1000 -m 0400 /deploy-key/deploy-key /ssh/deploy-key
