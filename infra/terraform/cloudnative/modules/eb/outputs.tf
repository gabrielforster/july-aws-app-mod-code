output "custom_registry_name" {
  description = "The custom registry name in EventBridge"
  value       = aws_schemas_registry.eb_custom_registry.name
}

output "event_bus_name" {
  description = "The name pf the event bus"
  value       = aws_cloudwatch_event_bus.ecommerce_event_bus.name
}
