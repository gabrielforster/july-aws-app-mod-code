resource "aws_schemas_schema" "eb_schema" {
  name          = var.schema_name
  registry_name = var.custom_registry
  type          = "OpenApi3"
  description   = format("Schema definition for the %s event", var.schema_name)

  content = file(
    "${path.module}/../../../../utils/${var.schema_service}/${var.schema_file}"
  )

}
