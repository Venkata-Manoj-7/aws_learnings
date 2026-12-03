data "archive_file" "order_lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/.."
  output_path = "${path.module}/order_lambda.zip"

  excludes = [
    ".git",
    ".gitignore",
    "terraform",
    "tests",
    "__tests__",
    "*.test.js",
    "*.md",
    "price-calculation-lambda"
  ]
}

resource "aws_lambda_function" "order_api" {
  function_name    = var.order_lambda_name
  role             = aws_iam_role.lambda_exec_role.arn
  handler          = "index.handler"
  runtime          = "nodejs24.x"
  filename         = data.archive_file.order_lambda_zip.output_path
  source_code_hash = data.archive_file.order_lambda_zip.output_base64sha256
  publish          = true
  timeout          = 10

  environment {
    variables = {
      ORDERS_TABLE_NAME = var.orders_table_name
      PRICE_LAMBDA_NAME = var.price_lambda_name
    }
  }
}

