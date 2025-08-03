variable "project_id" {
  description = "The project id for this project"
  type        = string
}

variable "app_name" {
  description = "The identifier for the EC2 instance"
  type        = string
}

variable "is_graviton" {
  description = "If true provision graviton EC2 vm, otherwise provision x86"
  type        = bool
}

variable "ec2_security_group" {
  description = "The SG for the EC2 instance"
  type        = string
}

variable "ec2_private_app_subnet" {
  description = "The subnet for the EC2 instance"
  type        = string
}

variable "ec2_instance_profile" {
  description = "The instance profile for the EC2 instance"
  type        = string
}

variable "ec2_userdata_folder" {
  description = "The folder for user data for an EC2 instance"
  type        = string
}

variable "ec2_userdata_file" {
  description = "The file for user data for an EC2 instance"
  type        = string
}

variable "s3_bucket_uri" {
  description = "The URI of the S3 bucket object"
  type        = string
}

variable "sm_creds_name" {
  description = "The name of the secret with the db credentials in Secrets Manager"
  type        = string
}
