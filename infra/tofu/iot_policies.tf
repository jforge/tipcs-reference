resource "aws_iot_policy" "publisher" {
  name = "${var.project_name}-${var.environment}-publisher"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "Connect"
        Effect   = "Allow"
        Action   = ["iot:Connect"]
        Resource = [local.publisher_client_arn]
      },
      {
        Sid      = "Publish"
        Effect   = "Allow"
        Action   = ["iot:Publish"]
        Resource = local.publish_topic_arns
      }
    ]
  })
}

resource "aws_iot_policy" "subscriber" {
  name = "${var.project_name}-${var.environment}-subscriber"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "Connect"
        Effect   = "Allow"
        Action   = ["iot:Connect"]
        Resource = [local.subscriber_client_arn]
      },
      {
        Sid      = "Subscribe"
        Effect   = "Allow"
        Action   = ["iot:Subscribe"]
        Resource = local.subscribe_filter_arns
      },
      {
        Sid      = "Receive"
        Effect   = "Allow"
        Action   = ["iot:Receive"]
        Resource = local.receive_topic_arns
      }
    ]
  })
}
