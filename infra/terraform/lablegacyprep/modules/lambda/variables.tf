variable "project_id" {
  description = "The project id for this project"
  type        = string
}

variable "function_name" {
  description = "The lambda function name"
  type        = string
}

variable "runtime" {
  description = "The lambda runtime"
  type        = string
}

variable "lambda_exec_role" {
  description = "The lambda exec role"
  type        = string
}

variable "private_subnets" {
  description = "The list of private subnets"
  type        = list(string)
}

variable "lambda_sg" {
  description = "The SG for the Lambda"
  type        = string
}

variable "lambda_filename" {
  description = "The filename with the code for the Lambda"
  type        = string
}

variable "sm_secret_name" {
  description = "The name of the secret in AWS Secrets Manager"
  type        = string
}
