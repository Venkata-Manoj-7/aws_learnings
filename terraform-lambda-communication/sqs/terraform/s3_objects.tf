resource "aws_s3_object" "producer_zip" {
  bucket      = aws_s3_bucket.lambda_artifacts.id
  key         = "lambda/producer.zip"
  source      = data.archive_file.producer_zip.output_path
  source_hash = data.archive_file.producer_zip.output_base64sha256
}

resource "aws_s3_object" "consumer_zip" {
  bucket      = aws_s3_bucket.lambda_artifacts.id
  key         = "lambda/consumer.zip"
  source      = data.archive_file.consumer_zip.output_path
  source_hash = data.archive_file.consumer_zip.output_base64sha256
}