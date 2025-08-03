variable "cluster_identifier" {
  description = "The identifier for DocumentDB cluster"
  type        = string
}

variable "instance_identifier" {
  description = "The identifier for DocumentDB instance"
  type        = string
}

variable "db_main_password" {
  description = "The password for DocumentDB instance"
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
