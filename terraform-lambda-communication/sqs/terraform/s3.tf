resource "aws_s3_bucket" "lambda_artifacts" {
  bucket = var.lambda_artifacts_bucket_name

  tags = {
    Name      = "SQS Lambda Deployment Artifacts"
    Project   = "SQS-Lambda-Communication"
    ManagedBy = "Terraform"
  }
}

resource "aws_s3_bucket_public_access_block" "lambda_artifacts" {
  bucket = aws_s3_bucket.lambda_artifacts.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}