variable "custom_registry" {
  description = "The name of the EventBridge custom registry"
  type        = string
}

variable "schema_name" {
  description = "The name of the schema"
  type        = string
}

variable "schema_service" {
  description = "The service name owner of the schema"
  type        = string
}

variable "schema_file" {
  description = "The file name of the schema"
  type        = string
}
