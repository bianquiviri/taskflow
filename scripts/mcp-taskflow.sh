#!/bin/sh
#
# Starts TaskFlow's local MCP server (stdio) by running `php artisan mcp:serve`
# inside the `app` container, so the server reuses the same database and
# environment as the application.
#
# The script resolves its own location, so it works from a checkout at any path
# (Linux and macOS) without editing absolute paths.
set -eu

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

export MCP_USER_EMAIL="${MCP_USER_EMAIL:-owner@taskflow.test}"
export APP_ENV="${APP_ENV:-local}"

exec docker compose -f "$ROOT/docker-compose.yml" exec -T \
    -e MCP_USER_EMAIL="$MCP_USER_EMAIL" \
    -e APP_ENV="$APP_ENV" \
    app php artisan mcp:serve
