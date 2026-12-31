resource "aws_s3_bucket" "lambda_artifacts" {
  bucket = var.lambda_artifacts_bucket_name

  tags = {
    Name      = "SQS Lambda Deployment Artifacts"
    Project   = "SQS-Lambda-Communication"
    ManagedBy = "Terraform"
  }
}