variable "eks_oidc_url" {
  description = "The URL of the EKS cluster OIDC"
  type        = string
}

variable "eks_oidc_arn" {
  description = "The ARN of the EKS cluster OIDC"
  type        = string
}

variable "eks_id" {
  description = "The id of the EKS cluster"
  type        = string
}

variable "eks_endpoint" {
  description = "The endpoint of the EKS cluster"
  type        = string
}

variable "eks_ca_cert" {
  description = "The CA cert of the EKS cluster"
  type        = string
}

variable "eks_vpc_id" {
  description = "The VPC ID of the EKS cluster"
  type        = string
}
