#!/usr/bin/env bash
set -e

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Starting local Flink + Kafka environment..."
docker compose -f "$ROOT_DIR/env/docker-compose.yml" up -d

echo "Containers:"
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo "Flink UI:     http://localhost:8081"
echo "Kafka broker: localhost:9092"

echo "Kafka UI (if configured) should be available at: http://localhost:8080"