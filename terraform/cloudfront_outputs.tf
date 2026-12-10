output "order_api_cloudfront_domain" {
  description = "CloudFront domain name for OrderApiTf"
  value       = aws_cloudfront_distribution.order_api_tf_cdn.domain_name
}