#!/bin/sh
# Writes $CONFIG_FILE_PATH/config.js with the env vars listed in CONFIG_VARS (comma separated),
# as window.__env = {"var":"value",...}. Replaces the json_env step of docker-nginx-spa.
set -eu

[ -n "${CONFIG_VARS:-}" ] || exit 0

json=""
for var in $(echo "$CONFIG_VARS" | tr ',' ' '); do
    value=$(printenv "$var" | sed 's/\\/\\\\/g; s/"/\\"/g' || true)
    json="${json:+$json,}\"$var\":\"$value\""
done

echo "window.__env = {$json}" > "${CONFIG_FILE_PATH:-/app}/config.js"
echo "$0: wrote ${CONFIG_FILE_PATH:-/app}/config.js"
