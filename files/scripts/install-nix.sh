#!/bin/sh
# Seeds the volume with the Nix store of the Nix image, owned by the user the Gateway runs as,
# so the agent can install packages with single-user Nix.
set -eu

[ -e /target/var/nix/db/db.sqlite ] && exit 0

cp -a /nix/. /target/
chown -R 1000:1000 /target
