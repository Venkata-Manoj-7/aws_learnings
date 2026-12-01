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