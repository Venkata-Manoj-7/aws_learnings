output "order_lambda_name" {
  description = "Name of Order API Lambda function"
  value       = aws_lambda_function.order_api.function_name
}

output "order_lambda_arn" {
  description = "ARN of Order API Lambda function"
  value       = aws_lambda_function.order_api.arn
}

output "order_lambda_version" {
  description = "Published version of Order API Lambda function"
  value       = aws_lambda_function.order_api.version
}

output "order_lambda_qualified_arn" {
  description = "Qualified ARN of published Order API Lambda version"
  value       = aws_lambda_function.order_api.qualified_arn
}

output "price_lambda_name" {
  description = "Name of price calculation Lambda function"
  value       = aws_lambda_function.price_calc.function_name
}

output "price_lambda_arn" {
  description = "ARN of price calculation Lambda function"
  value       = aws_lambda_function.price_calc.arn
}