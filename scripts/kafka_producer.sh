#!/usr/bin/env bash
set -e

TOPIC="${1:-clickstream-events}"

echo "Producing to topic: $TOPIC"
docker exec -it kafka \
  kafka-console-producer \
  --broker-list kafka:9092 \
  --topic "$TOPIC"
