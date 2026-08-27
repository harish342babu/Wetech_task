resource "aws_load_balancer" "prod_lb" {
    name               = "prod-lb"
    internal           = false
    load_balancer_type = "application"
    security_groups    = [aws_security_group.prod_sg.id]
    subnets            = [aws_subnet.prod_subnet_1.id, aws_subnet.prod_subnet_2.id]
  
}

resource "aws_lb_target_group" "prod_tg" {
    name     = "prod-tg"
    port     = 80
    protocol = "HTTP"
    vpc_id   = aws_vpc.prod_vpc.id
  
}

resource "aws_lb_listener" "prod_listener" {
    load_balancer_arn = aws_load_balancer.prod_lb.arn
    port              = 80
    protocol          = "HTTP"
  
    default_action {
      type             = "forward"
      target_group_arn = aws_lb_target_group.prod_tg.arn
    }
}