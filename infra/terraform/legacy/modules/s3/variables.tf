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

variable "s3_object_name" {
  description = "The name of the object to upload to the S3 bucket"
  type        = string
}
