variable "project_id" {
  description = "The project id for this project"
  type        = string
}

variable "db_main_password" {
  description = "The password for aurora"
  type        = string
}

variable "secret_name" {
  description = "The name of the secret"
  type        = string
}

variable "main_username" {
  description = "username for cluster"
  type        = string
}

variable "endpoint" {
  description = "endpoint for cluster"
  type        = string
}

variable "port" {
  description = "port for cluster"
  type        = string
}

variable "database" {
  description = "database for cluster"
  type        = string
}

variable "engine" {
  description = "engine for cluster"
  type        = string
}
