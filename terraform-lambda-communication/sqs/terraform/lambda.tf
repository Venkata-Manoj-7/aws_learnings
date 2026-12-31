# Producer Lambda Function
resource "aws_lambda_function" "producer" {
  function_name = var.producer_function_name
  role          = aws_iam_role.producer_role.arn
  runtime       = "nodejs24.x"
  handler       = "index.handler"

  s3_bucket        = aws_s3_bucket.lambda_artifacts.id
  s3_key           = aws_s3_object.producer_zip.key
  source_code_hash = data.archive_file.producer_zip.output_base64sha256

  timeout = var.lambda_timeout

  environment {
    variables = {
      SQS_QUEUE_URL = aws_sqs_queue.orders_queue.url
    }
  }

  tags = {
    Name      = var.producer_function_name
    Project   = "SQS-Lambda-Communication"
    ManagedBy = "Terraform"
  }
}

# Consumer Lambda Function
resource "aws_lambda_function" "consumer" {
  function_name = var.consumer_function_name
  role          = aws_iam_role.consumer_role.arn
  runtime       = "nodejs24.x"
  handler       = "index.handler"

  s3_bucket        = aws_s3_bucket.lambda_artifacts.id
  s3_key           = aws_s3_object.consumer_zip.key
  source_code_hash = data.archive_file.consumer_zip.output_base64sha256

  timeout = var.lambda_timeout

  tags = {
    Name      = var.consumer_function_name
    Project   = "SQS-Lambda-Communication"
    ManagedBy = "Terraform"
  }
}