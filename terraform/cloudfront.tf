resource "aws_cloudfront_distribution" "order_api_tf_cdn" {
  enabled         = true
  is_ipv6_enabled = true
  comment         = "CloudFront distribution for ${var.api_name} (${var.stage_name})"

  origin {
    domain_name = var.api_gateway_domain
    origin_id   = "${var.api_name}-${var.stage_name}"
    origin_path = "/${var.stage_name}"

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  default_cache_behavior {
    target_origin_id       = "${var.api_name}-${var.stage_name}"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
    cached_methods         = ["GET", "HEAD"]
    cache_policy_id        = var.caching_disabled_policy_id
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }
}


output "order_api_cloudfront_domain" {
  description = "CloudFront domain name for OrderApiTf"
  
}