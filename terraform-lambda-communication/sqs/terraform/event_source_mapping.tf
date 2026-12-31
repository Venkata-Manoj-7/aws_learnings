resource "aws_lambda_event_source_mapping" "sqs_to_consumer" {
  event_source_arn = aws_sqs_queue.orders_queue.arn
  function_name    = aws_lambda_function.consumer.arn

  batch_size = 10
  enabled    = true

  function_response_types = [
    "ReportBatchItemFailures"
  ]
}