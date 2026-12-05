# openclaw-template

A Helm chart that runs one OpenClaw Gateway for one persona. Each persona is its own release in its
own namespace, with its own Discord bot, model provider key and workspace repository, so no
credential is shared between personas. Resources are named after the release.

## Configuration

`files/openclaw.json` is shared by every release. It is mounted read-only with
`OPENCLAW_CONFIG_READONLY=1`, so the Gateway never rewrites it and the repository stays the only
source of the configuration. A checksum annotation rolls the Deployment when it changes.

The chart does not install the Discord plugin. Gateway startup repair installs the plugin a
configured channel needs, matching the Gateway's version.

## Secrets

The chart reads credentials from the Secret that `secretName` names. The Secret must hold these
keys:

- `OPENCLAW_GATEWAY_TOKEN`
- `DISCORD_BOT_TOKEN`
- `OPENCODE_API_KEY`
- `GITHUB_DEPLOY_KEY`
