resource "aws_lambda_function" "producer" {
  function_name    = var.producer_function_name
  role             = aws_iam_role.producer_role.arn
  handler          = "index.handler"
  runtime          = "nodejs24.x"
  filename         = data.archive_file.producer_zip.output_path
  source_code_hash = data.archive_file.producer_zip.output_base64sha256

  environment {
    variables = {
      CONSUMER_LAMBDA_NAME = aws_lambda_function.consumer.function_name
    }
  }
}

resource "aws_lambda_function" "consumer" {
  function_name    = var.consumer_function_name
  role             = aws_iam_role.consumer_role.arn
  handler          = "index.handler"
  runtime          = "nodejs24.x"
  filename         = data.archive_file.consumer_zip.output_path
  source_code_hash = data.archive_file.consumer_zip.output_base64sha256
}