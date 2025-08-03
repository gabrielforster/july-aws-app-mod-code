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

variable "lambda_filename" {
  description = "The filename with the code for the Lambda"
  type        = string
}

variable "backend_protocol" {
  description = "The protocol for the backend app"
  type        = string
}

variable "backend_host" {
  description = "The host for the backend app"
  type        = string
}
