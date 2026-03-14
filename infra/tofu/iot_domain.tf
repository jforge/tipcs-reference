# Optional custom broker domain, disabled by default.
# Enable only after you have an ACM certificate for your domain.

resource "aws_iot_domain_configuration" "custom" {
  count = var.enable_custom_domain ? 1 : 0

  name = replace(var.custom_domain_name, ".", "-")
  domain_name = var.custom_domain_name
  server_certificate_arns = [
    var.server_certificate_arn
  ]
  service_type             = "DATA"
  tls_config {
    security_policy = "TLS12"
  }

  dynamic "authorizer_config" {
    for_each = var.authorizer_name != "" ? [1] : []
    content {
      default_authorizer_name = var.authorizer_name
      allow_authorizer_override = true
    }
  }
}
