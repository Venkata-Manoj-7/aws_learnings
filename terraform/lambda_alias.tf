
resource "aws_lambda_alias" "dev" {
  name             = "dev"
  description      = "Development alias for OrderApiLambda"
  function_name    = aws_lambda_function.order_api.function_name
  function_version = "1"
  routing_config{
    additional_version_weights={
      "2"=0.1
    }
  }
}

resource "aws_lambda_alias" "production" {
  name             = "production"
  description      = "Production alias for OrderApiLambda"
  function_name    = aws_lambda_function.order_api.function_name
  function_version = "1"
}