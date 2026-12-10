resource "aws_wafv2_web_acl" "order_api_waf" {
name = "order-api-waf"
description = "AWS WAF protection for Order API Gateway"
scope = "REGIONAL"
default_action {
allow {}
}
visibility_config {
cloudwatch_metrics_enabled = true
metric_name = "order-api-waf-metrics"
sampled_requests_enabled = true
}
tags = {
Project = "OrderApiWaf"
ManagedBy = "Terraform"
}
}
  