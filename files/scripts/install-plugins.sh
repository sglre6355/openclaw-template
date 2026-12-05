#!/bin/sh
# Installs the external plugins the configuration uses before the Gateway starts.
# The Gateway resolves the Discord token only when the plugin is present at startup.
set -eu

openclaw() {
  node /app/dist/index.js "$@"
}

# Installing writes plugin config, which the Gateway's read-only config does not allow.
mkdir -p "$(dirname "$OPENCLAW_CONFIG_PATH")"
echo '{}' >"$OPENCLAW_CONFIG_PATH"

runtime=$(openclaw --version | awk '{print $2}')

for plugin in discord=@openclaw/discord parallel=@openclaw/parallel-plugin; do
  id=${plugin%%=*}
  package=${plugin#*=}
  installed=$(openclaw plugins inspect "$id" --json 2>/dev/null | node -e '
    let body = "";
    process.stdin.on("data", (chunk) => (body += chunk));
    process.stdin.on("end", () => {
      try {
        process.stdout.write(JSON.parse(body).plugin.version);
      } catch {}
    });
  ')
  if [ "$installed" != "$runtime" ]; then
    openclaw plugins install "$package" --force --accept-capabilities
  fi
done
