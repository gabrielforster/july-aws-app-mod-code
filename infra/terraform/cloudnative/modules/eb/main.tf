resource "aws_schemas_registry" "eb_custom_registry" {
  name        = format("%s-registry", var.project_id)
  description = format("Customer registry for the %s architecture", var.project_id)
}

resource "aws_cloudwatch_event_bus" "ecommerce_event_bus" {
  name = format("%s-bus", var.project_id)
}
