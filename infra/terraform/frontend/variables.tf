variable "project_id" {
  description = "The project id for this project"
  type        = string
}

variable "aws_region" {
  description = "The AWS region where the infrastructure will be created"
  type        = string
}

variable "backend_dns" {
  description = "The ALB DNS for the backend"
  type        = string
}
