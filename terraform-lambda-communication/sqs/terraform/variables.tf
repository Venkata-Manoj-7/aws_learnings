variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
}

variable "sqs_queue_name" {
  description = "Name of the main SQS queue"
  type        = string
}

variable "sqs_dlq_name" {
  description = "Name of the SQS Dead Letter Queue"
  type        = string
}

variable "max_receive_count" {
  description = "Maximum number of receives before moving a message to DLQ"
  type        = number
  default     = 3
}

variable "sqs_message_retention_seconds" {
  description = "How long messages are retained in the main queue"
  type        = number
  default     = 345600
}

variable "dlq_message_retention_seconds" {
  description = "How long messages are retained in the DLQ"
  type        = number
  default     = 1209600
}

variable "sqs_receive_wait_time_seconds" {
  description = "Wait time for SQS long polling"
  type        = number
  default     = 20
}
variable "sqs_visibility_timeout_seconds" {
  description = "Visibility timeout for SQS messages in seconds"
  type        = number
  default     = 60
}
variable "producer_role_name" {
  description = "IAM role name for Producer Lambda"
  type        = string
}

variable "consumer_role_name" {
  description = "IAM role name for Consumer Lambda"
  type        = string
}
variable "lambda_artifacts_bucket_name" {
  description = "S3 bucket name for Lambda deployment packages"
  type        = string
}

variable "producer_function_name" {
  description = "Name of Producer Lambda function"
  type        = string
}

variable "consumer_function_name" {
  description = "Name of Consumer Lambda function"
  type        = string
}

variable "lambda_timeout" {
  description = "Timeout for Lambda functions in seconds"
  type        = number
  default     = 10
}