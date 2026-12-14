output "waf_web_acl_id" {
description = "ID of the AWS WAF Web ACL"
value       = aws_wafv2_web_acl.order_api_waf.id
}

output "waf_web_acl_arn" {
description = "ARN of the AWS WAF Web ACL"
value       = aws_wafv2_web_acl.order_api_waf.arn
}

output "api_gateway_id" {
description = "ID of the existing API Gateway"
value       = local.api_gateway_id
}

output "api_gateway_stage_name" {
description = "Name of the protected API Gateway stage"
value       = var.api_gateway_stage
}

output "api_gateway_stage_arn" {
description = "ARN of the protected API Gateway stage"
value       = local.api_gateway_stage_arn
}

output "api_invoke_url" {
description = "Invoke URL for the protected API Gateway stage"
value       = local.api_invoke_url
}
