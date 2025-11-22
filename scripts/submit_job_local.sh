#!/usr/bin/env bash
set -e

JAR_PATH="jobs/clickstream-processor/target/clickstream-processor-1.0-SNAPSHOT.jar"

echo "Submitting job: $JAR_PATH"

# Ensure the target directory exists inside the JobManager container
docker exec flink-jobmanager mkdir -p /opt/flink/usrlib

docker cp $JAR_PATH flink-jobmanager:/opt/flink/usrlib/clickstream.jar

docker exec -it flink-jobmanager \
  flink run -c com.harolen.flink.App /opt/flink/usrlib/clickstream.jar
