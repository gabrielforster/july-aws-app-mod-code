variable "cluster_name" {
  description = "The name of the EKS cluster"
  type        = string
}

variable "public_subnets" {
  description = "The list of public subnets for the managed nodes"
  type        = list(string)
}

variable "private_subnets" {
  description = "The list of private subnets for the managed nodes"
  type        = list(string)
}

variable "eks_cluster_role" {
  description = "The EKS cluster role"
  type        = string
}

variable "eks_node_group_role" {
  description = "The EKS node group role"
  type        = string
}

variable "db_security_group" {
  description = "db security group"
  type        = string
}

variable "ecommerce_dev_namespace" {
  description = "The dev namespace where the microservices are deployed for development environment"
  type        = string
}

variable "ecommerce_prod_namespace" {
  description = "The prod namespace where the microservices are deployed for development environment"
  type        = string
}

variable "eks_orders_dev_pod_identity_role" {
  description = "The Orders Dev Pod identity role"
  type        = string
}

variable "eks_payments_dev_pod_identity_role" {
  description = "The Payments Dev Pod identity role"
  type        = string
}

variable "eks_shipments_dev_pod_identity_role" {
  description = "The Shipments Dev Pod identity role"
  type        = string
}

variable "eks_orders_prod_pod_identity_role" {
  description = "The Orders Prod Pod identity role"
  type        = string
}

variable "eks_payments_prod_pod_identity_role" {
  description = "The Payments Prod Pod identity role"
  type        = string
}

variable "eks_shipments_prod_pod_identity_role" {
  description = "The Shipments Prod Pod identity role"
  type        = string
}

variable "eks_customers_dev_pod_identity_role" {
  description = "The Customers Dev Pod identity role"
  type        = string
}

variable "eks_customers_prod_pod_identity_role" {
  description = "The Customers Prod Pod identity role"
  type        = string
}

variable "payments_sa" {
  description = "Service Account for payments microservice in dev env"
  type        = string
}

variable "orders_sa" {
  description = "Service Account for orders microservice in dev env"
  type        = string
}

variable "shipments_sa" {
  description = "Service Account for shipments microservice in dev env"
  type        = string
}

variable "customers_sa" {
  description = "Service Account for customers microservice in dev env"
  type        = string
}

variable "ng_graviton" {
  description = "Provision Graviton node group if true, otherwise provision x86"
  type        = bool
}
