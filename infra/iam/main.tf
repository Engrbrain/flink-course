resource "aws_iam_role" "kda_role" {
  name = "kda-flink-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "kinesisanalytics.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_policy" "kda_policy" {
  name = "kda-flink-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "kinesis:*"
        ]
        Effect   = "Allow"
        Resource = "*"
      },
      {
        Action = [
          "logs:*"
        ]
        Effect   = "Allow"
        Resource = "*"
      },
      {
        Action = [
          "s3:GetObject"
        ]
        Effect   = "Allow"
        Resource = "arn:aws:s3:::flink-artifacts/*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "attach_kda" {
  role       = aws_iam_role.kda_role.name
  policy_arn = aws_iam_policy.kda_policy.arn
}
