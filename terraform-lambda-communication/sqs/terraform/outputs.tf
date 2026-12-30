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
output "producer_role_name" {
  description = "Producer Lambda IAM role name"
  value       = aws_iam_role.producer_role.name
}

output "producer_role_arn" {
  description = "Producer Lambda IAM role ARN"
  value       = aws_iam_role.producer_role.arn
}

output "consumer_role_name" {
  description = "Consumer Lambda IAM role name"
  value       = aws_iam_role.consumer_role.name
}

output "consumer_role_arn" {
  description = "Consumer Lambda IAM role ARN"
  value       = aws_iam_role.consumer_role.arn
}