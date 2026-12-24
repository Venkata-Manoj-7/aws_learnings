variable "aws_region" {
  description = "AWS region for Lambda resources"
  type        = string
  default     = "eu-north-1"
}

variable "producer_function_name" {
  description = "Name of the Producer Lambda"
  type        = string
  default     = "AsyncProducerLambda"
}

variable "consumer_function_name" {
  description = "Name of the Consumer Lambda"
  type        = string
  default     = "AsyncConsumerLambda"
}