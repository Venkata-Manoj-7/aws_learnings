data "archive_file" "price_lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/../price-calculation-lambda"
  output_path = "${path.module}/.terraform/price_lambda.zip"
  excludes    = ["terraform", "terraform/**", "*.zip", ".git", ".git/**"]
}

resource "aws_lambda_function" "price_calc" {
  function_name    = var.price_lambda_name
  role             = aws_iam_role.lambda_exec_role.arn
  handler          = "index.handler"
  runtime          = "nodejs24.x"
  filename         = data.archive_file.price_lambda_zip.output_path
  source_code_hash = data.archive_file.price_lambda_zip.output_base64sha256
  timeout          = 10
}