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

  # Rule 2: Custom IP checking rule
  rule {
    name     = "BlockSpecificIP"
    priority = 2

    action {
      count {}
    }

    statement {
      ip_set_reference_statement {
        arn = aws_wafv2_ip_set.blocked_ips.arn
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "block-specific-ip"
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

# IP Set: List of IP addresses to check
resource "aws_wafv2_ip_set" "blocked_ips" {
  name               = "order-api-blocked-ips"
  description        = "IP addresses to check for Order API"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"

  addresses = [
    "203.0.113.10/32"
  ]

  tags = {
    Project   = "OrderApiWaf"
    ManagedBy = "Terraform"
  }
}

resource "aws_wafv2_web_acl_association" "order_api_association" {
  resource_arn = local.api_gateway_stage_arn
  web_acl_arn  = aws_wafv2_web_acl.order_api_waf.arn
}