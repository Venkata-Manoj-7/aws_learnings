resource "aws_wafv2_web_acl" "order_api_waf" {
  name        = "order-api-waf"
  description = "AWS WAF protection for Order API Gateway"
  scope       = "REGIONAL"
  default_action {
    allow {}
  }
  # AWS Managed Rules
  rule {
    name     = "AWSManagedRulesCommonRuleSet"
    priority = 1
    override_action {
      count {}
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "aws-managed-common-rule-set"
      sampled_requests_enabled   = true
    }
  }
  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "order-api-waf-metrics"
    sampled_requests_enabled   = true
  }
  tags = {
    Project   = "OrderApiWaf"
    ManagedBy = "Terraform"
  }
}

