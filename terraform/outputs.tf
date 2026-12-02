output "order_lambda_name" {
  description = "Name of Lambda 1 (OrderApiLambda)"
  value       = aws_lambda_function.order_api.function_name
}

output "order_lambda_arn" {
  description = "ARN of Lambda 1 (OrderApiLambda)"
  value       = aws_lambda_function.order_api.arn
}

output "price_lambda_name" {
  value = aws_lambda_function.price_calc.function_name
}

output "price_lambda_arn" {
  value = aws_lambda_function.price_calc.arn
}

output "order_lamdha_version" {
  description = "Publish version of order pai lambdha"
  value       = aws_lambda_function.order_api.version

}
output "order_lamdha_qualified_arn" {
  description = "Qualified arn of the published OrderapiLamdha Version"
  value       = aws_lambda_function.order_api.qualified_arn
}

