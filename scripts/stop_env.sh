#!/usr/bin/env bash
set -e

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Stopping local Flink + Kafka environment..."
docker compose -f "$ROOT_DIR/env/docker-compose.yml" down -v
