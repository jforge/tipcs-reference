data "aws_caller_identity" "current" {}

data "aws_iot_endpoint" "data" {
  endpoint_type = "iot:Data-ATS"
}

locals {
  publisher_client_arn = "arn:aws:iot:${var.aws_region}:${data.aws_caller_identity.current.account_id}:client/${var.project_name}-publisher-*"
  subscriber_client_arn = "arn:aws:iot:${var.aws_region}:${data.aws_caller_identity.current.account_id}:client/${var.project_name}-subscriber-*"

  publish_topic_arns = [
    for prefix in var.publish_topic_prefixes :
    "arn:aws:iot:${var.aws_region}:${data.aws_caller_identity.current.account_id}:topic/${trim(prefix, "/")}*"
  ]

  subscribe_filter_arns = [
    for filter in var.subscribe_topic_filters :
    "arn:aws:iot:${var.aws_region}:${data.aws_caller_identity.current.account_id}:topicfilter/${filter}"
  ]

  receive_topic_arns = [
    for topic in var.subscribe_receive_topics :
    "arn:aws:iot:${var.aws_region}:${data.aws_caller_identity.current.account_id}:topic/${topic}"
  ]
}
