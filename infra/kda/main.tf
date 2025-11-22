resource "aws_kinesisanalyticsv2_application" "flink_app" {
  name                   = "flink-clickstream-app"
  runtime_environment    = "FLINK-1_18"
  service_execution_role = aws_iam_role.kda_role.arn

  application_configuration {
    application_code_configuration {
      code_content {
        s3_content_location {
          bucket_arn = "arn:aws:s3:::flink-artifacts"
          file_key   = "clickstream-processor.jar"
        }
      }
      code_content_type = "ZIPFILE"
    }

    flink_application_configuration {
      checkpoint_configuration {
        configuration_type = "DEFAULT"
      }
      monitoring_configuration {
        configuration_type = "DEFAULT"
      }
    }

    environment_properties {
      property_group {
        property_group_id = "flinkProperties"
        property_map = {
          input_stream  = aws_kinesis_stream.clickstream_in.name
          output_stream = aws_kinesis_stream.clickstream_out.name
        }
      }
    }
  }
}
