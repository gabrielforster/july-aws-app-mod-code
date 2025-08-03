variable "project_id" {
  description = "The project id for this project"
  type        = string
}

variable "alb_name" {
  description = "The name of the ALB"
  type        = string
}

variable "vpc_id" {
  description = "The id of the VPC"
  type        = string
}

variable "public_subnets" {
  description = "The list of public subnets in the VPC"
  type        = list(string)
}

variable "ec2_security_group" {
  description = "The SG for the EC2 instance"
  type        = string
}

variable "alb_tg_port" {
  description = "The target group port where the app resides"
  type        = number
}

variable "alb_tg_path" {
  description = "The app path where the app resises"
  type        = string
}

variable "ec2_instance_id" {
  description = "The instance ID of the EC2"
  type        = string
}
