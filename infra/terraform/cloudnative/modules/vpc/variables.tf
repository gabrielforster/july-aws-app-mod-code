variable "project_id" {
  description = "The project id for this project"
  type        = string
}

variable "vpc_cidr" {
  description = "The VPC CIDR range"
  type        = string
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "List of CIDR for public subnets"
  type        = list(string)
}

variable "private_app_subnet_cidrs" {
  description = "List of CIDR for EKS managed nodes on private subnets"
  type        = list(string)
}

variable "private_app_eks_cp_subnet_cidrs" {
  description = "List of CIDR for EKS control plane on private subnets"
  type        = list(string)
}

variable "private_db_subnet_cidrs" {
  description = "List of CIDR for databases on private subnets"
  type        = list(string)
}
