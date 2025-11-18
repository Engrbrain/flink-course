#!/usr/bin/env bash
set -e

TOPIC="${1:-clickstream-events}"

echo "Consuming from topic: $TOPIC"
docker exec -it kafka \
  kafka-console-consumer \
  --bootstrap-server kafka:9092 \
  --topic "$TOPIC" \
  --from-beginning
