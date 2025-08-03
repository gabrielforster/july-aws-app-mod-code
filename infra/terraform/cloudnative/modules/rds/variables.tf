variable "instance_identifier" {
  description = "The identifier for rds instance"
  type        = string
}

variable "database_name" {
  description = "The name of the rds instance"
  type        = string
}

variable "db_main_password" {
  description = "The password for rds instance"
  type        = string
}

variable "db_subnet_group_name" {
  description = "Subnet group name"
  type        = string
}

variable "db_security_group" {
  description = "db security group"
  type        = string
}
