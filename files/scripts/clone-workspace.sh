#!/bin/sh
set -eu

workspace=/home/node/.openclaw/workspace
[ -d "$workspace/.git" ] && exit 0

ssh_command="ssh -i /home/node/.ssh/deploy-key -o IdentitiesOnly=yes -o UserKnownHostsFile=/etc/openclaw/known_hosts"
GIT_SSH_COMMAND="$ssh_command" git clone "$WORKSPACE_REPOSITORY" "$workspace"
git -C "$workspace" config core.sshCommand "$ssh_command"
git -C "$workspace" config user.name "$PERSONA"
git -C "$workspace" config user.email "$PERSONA@openclaw.invalid"
