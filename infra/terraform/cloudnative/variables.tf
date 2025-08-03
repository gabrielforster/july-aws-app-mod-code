variable "project_id" {
  description = "The project id for this project"
  type        = string
}

variable "aws_region" {
  description = "The AWS region where the infrastructure will be created"
  type        = string
}

variable "is_graviton" {
  description = "If true provision graviton EKS node groups, otherwise provision x86 node groups"
  type        = bool
}

