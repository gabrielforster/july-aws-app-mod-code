output "sqs_queue_arn" {
  description = "The ARN the SQS queue"
  value       = aws_sqs_queue.sqs_queue.arn
}
