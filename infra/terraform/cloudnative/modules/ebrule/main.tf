resource "aws_cloudwatch_event_rule" "eb_custom_event_rule" {
  name           = format("%s-rule", var.rule_name)
  description    = format("Rule %s to send custom events to specific target", var.rule_name)
  event_bus_name = var.event_bus_name

  event_pattern = jsonencode({
    detail-type = [
      "${var.rule_detail_type}"
    ]
  })
}

resource "aws_cloudwatch_event_target" "sqs_target_for_rule" {
  rule           = aws_cloudwatch_event_rule.eb_custom_event_rule.name
  arn            = var.target_sqs_queue
  event_bus_name = var.event_bus_name
}
