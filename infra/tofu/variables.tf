variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "tipcs"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "prod"
}

variable "publish_topic_prefixes" {
  description = "Topic prefixes allowed for publisher clients"
  type        = list(string)
  default     = ["game/"]
}

variable "subscribe_topic_filters" {
  description = "Topic filters allowed for the Telegraf subscriber"
  type        = list(string)
  default     = ["game/#"]
}

variable "subscribe_receive_topics" {
  description = "Topic patterns allowed for receive actions"
  type        = list(string)
  default     = ["game/*"]
}

variable "enable_custom_domain" {
  description = "Set true to enable a custom IoT Core domain configuration"
  type        = bool
  default     = false
}

variable "custom_domain_name" {
  description = "Custom broker domain, for example mq.example.com"
  type        = string
  default     = ""
}

variable "server_certificate_arn" {
  description = "ACM certificate ARN for the custom broker domain"
  type        = string
  default     = ""
}

variable "authorizer_name" {
  description = "Optional custom authorizer name to attach to the domain configuration"
  type        = string
  default     = ""
}
