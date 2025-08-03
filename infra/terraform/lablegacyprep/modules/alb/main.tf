resource "aws_lb" "alb" {
  name               = format("%s-%s", var.project_id, var.alb_name)
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.alb_security_group]
  idle_timeout       = 60
  subnets            = [element(var.public_subnets, 0), element(var.public_subnets, 1)]

  tags = {
    Project = "appmod-journey-alb"
  }
}
