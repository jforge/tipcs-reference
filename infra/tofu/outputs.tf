output "iot_data_endpoint_ats" {
  description = "AWS IoT Core Data-ATS endpoint"
  value       = data.aws_iot_endpoint.data.endpoint_address
}

output "publisher_policy_name" {
  value = aws_iot_policy.publisher.name
}

output "subscriber_policy_name" {
  value = aws_iot_policy.subscriber.name
}

output "custom_domain_name" {
  value       = var.enable_custom_domain ? aws_iot_domain_configuration.custom[0].domain_name : null
  description = "Configured custom broker domain, if enabled"
}
