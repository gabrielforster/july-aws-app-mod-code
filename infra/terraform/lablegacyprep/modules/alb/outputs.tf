output "dns_name" {
  description = "The DNS name of the load balancer"
  value       = aws_lb.alb.dns_name
}

output "alb_arn" {
  description = "The ARN name of the load balancer"
  value       = aws_lb.alb.arn
}
