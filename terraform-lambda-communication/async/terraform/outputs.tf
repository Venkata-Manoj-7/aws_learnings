output "producer_lambda_name" {
  description = "Name of the Producer Lambda"
  value       = aws_lambda_function.producer.function_name
}

output "producer_lambda_arn" {
  description = "ARN of the Producer Lambda"
  value       = aws_lambda_function.producer.arn
}

output "consumer_lambda_name" {
  description = "Name of the Consumer Lambda"
  value       = aws_lambda_function.consumer.function_name
}

output "consumer_lambda_arn" {
  description = "ARN of the Consumer Lambda"
  value       = aws_lambda_function.consumer.arn
}