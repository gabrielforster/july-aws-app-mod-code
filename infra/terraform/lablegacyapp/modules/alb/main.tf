resource "aws_lb_target_group" "alb_target_group" {
  name        = format("%s-tg", var.project_id)
  port        = var.alb_tg_port
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = var.vpc_id

  health_check {
    enabled             = true
    path                = var.alb_tg_path
    port                = var.alb_tg_port
    protocol            = "HTTP"
    healthy_threshold   = 2
    unhealthy_threshold = 2
    interval            = 10
    timeout             = 5
    matcher             = "200"
  }

}

resource "aws_lb_listener" "http" {
  load_balancer_arn = var.alb_arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.alb_target_group.arn
  }
}

resource "aws_lb_target_group_attachment" "app" {
  target_group_arn = aws_lb_target_group.alb_target_group.arn
  target_id        = var.ec2_instance_id
  port             = var.alb_tg_port
}
