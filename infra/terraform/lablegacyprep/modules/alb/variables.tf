variable "project_id" {
  description = "The project id for this project"
  type        = string
}

variable "alb_name" {
  description = "The name of the ALB"
  type        = string
}

variable "public_subnets" {
  description = "The list of public subnets in the VPC"
  type        = list(string)
}

variable "alb_security_group" {
  description = "The SG for the ALB instance"
  type        = string
}
