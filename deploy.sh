#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/NekoYo1/shvirtd-example-python.git"
TARGET_DIR="/opt/shvirtd-example-python"

if [ ! -d "$TARGET_DIR" ]; then
    git clone "$REPO_URL" "$TARGET_DIR"
else
    git -C "$TARGET_DIR" pull
fi

cd "$TARGET_DIR"
docker compose up -d --build
