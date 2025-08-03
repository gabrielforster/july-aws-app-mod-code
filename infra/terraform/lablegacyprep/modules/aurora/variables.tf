variable "project_id" {
  description = "The project id for this project"
  type        = string
}

variable "cluster_identifier" {
  description = "The identifier for Aurora cluster"
  type        = string
}

variable "database_name" {
  description = "The name of the Aurora database"
  type        = string
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
}

variable "db_main_password" {
  description = "The password for aurora"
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
