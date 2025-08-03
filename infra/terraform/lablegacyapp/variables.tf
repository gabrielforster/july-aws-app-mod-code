variable "project_id" {
  description = "The project id for this project"
  type        = string
}

variable "aws_region" {
  description = "The AWS region where the infrastructure will be created"
  type        = string
}

variable "is_graviton" {
  description = "If true provision graviton EC2 vm, otherwise provision x86"
  type        = bool
}

variable "bucket_id" {
  description = "The S3 bucket ID for the legacy stack"
  type        = string
}

variable "bucket_arn" {
  description = "The S3 bucket arn for the legacy stack"
  type        = string
}

variable "vpc_id" {
  description = "The VPC ID for the legacy stack"
  type        = string
}

variable "ec2_security_group" {
  description = "The EC2 SG for the legacy stack"
  type        = string
}

variable "ec2_private_subnet" {
  description = "The EC2 private subnet for the legacy stack"
  type        = string
}

variable "iam_ec2_inst_profile" {
  description = "The EC2 instance profile for the legacy stack"
  type        = string
}

variable "sm_secret_name" {
  description = "The SM name for the legacy stack"
  type        = string
}

variable "alb_arn" {
  description = "The ALB ARN for the legacy stack"
  type        = string
}
