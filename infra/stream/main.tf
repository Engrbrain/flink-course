resource "aws_kinesis_stream" "clickstream_in" {
  name             = "clickstream-in"
  shard_count      = 1
  retention_period = 24
}

resource "aws_kinesis_stream" "clickstream_out" {
  name        = "clickstream-out"
  shard_count = 1
}