output "sqs_queue_name" {
  description = "Name of the main SQS queue"
  value       = aws_sqs_queue.orders_queue.name
}

output "sqs_queue_url" {
  description = "URL of the main SQS queue"
  value       = aws_sqs_queue.orders_queue.url
}

output "sqs_queue_arn" {
  description = "ARN of the main SQS queue"
  value       = aws_sqs_queue.orders_queue.arn
}

output "sqs_dlq_name" {
  description = "Name of the Dead Letter Queue"
  value       = aws_sqs_queue.orders_dlq.name
}

output "sqs_dlq_arn" {
  description = "ARN of the Dead Letter Queue"
  value       = aws_sqs_queue.orders_dlq.arn
}