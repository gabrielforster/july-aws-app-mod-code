variable "rule_name" {
  description = "The name for an EB rule"
  type        = string
}

variable "rule_detail_type" {
  description = "The detail type for an EB rule"
  type        = string
}

variable "target_sqs_queue" {
  description = "The ARN the SQS queue"
  type        = string
}

variable "event_bus_name" {
  description = "The name of the event bus"
  type        = string
}
