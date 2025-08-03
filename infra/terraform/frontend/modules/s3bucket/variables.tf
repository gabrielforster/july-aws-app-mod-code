variable "project_id" {
  description = "The project id for this project"
  type        = string
}

variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "random_suffix_name" {
  description = "The random suffix for the S3 bucket"
  type        = string
}
