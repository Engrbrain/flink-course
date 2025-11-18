#!/usr/bin/env bash
set -e

JAR_PATH="${1:-jobs/clickstream-processor/target/clickstream-processor-1.0-SNAPSHOT.jar}"

if [ ! -f "$JAR_PATH" ]; then
  echo "JAR not found at $JAR_PATH. Build it first with 'mvn clean package'."
  exit 1
fi

echo "Submitting job: $JAR_PATH"

docker exec -it flink-jobmanager \
  flink run -c com.harolen.flink.App /opt/flink/usrlib/job.jar
