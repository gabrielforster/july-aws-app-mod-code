output "ec2_instance_id" {
  description = "The id of the EC2 instance"
  value       = aws_instance.ec2_instance_app.id
}
