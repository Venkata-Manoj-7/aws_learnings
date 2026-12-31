data "archive_file" "producer_zip" {
  type        = "zip"
  source_dir  = "${path.module}/../producer"
  output_path = "${path.module}/producer.zip"
  excludes    = local.lambda_excludes
}

data "archive_file" "consumer_zip" {
  type        = "zip"
  source_dir  = "${path.module}/../consumer"
  output_path = "${path.module}/consumer.zip"
  excludes    = local.lambda_excludes
}