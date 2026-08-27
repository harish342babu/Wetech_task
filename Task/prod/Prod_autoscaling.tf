resource "aws_launch_template" "prod_launch_template" {
  name_prefix   = "prod-launch-template-"
  image_id      = var.ami_name
  instance_type = var.instance_type
  key_name      = var.key_name


  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.prod_sg.id]
  }

  lifecycle {
    create_before_destroy = true
  }
  
}

resource "aws_autoscaling_group" "prod_autoscaling_group" {
  name_prefix      = "prod-asg-"
  launch_template {
    id      = aws_launch_template.prod_launch_template.id
    version = "$Latest"
  }
  min_size         = 2
  max_size         = 4
  desired_capacity = 2
  vpc_zone_identifier = [aws_subnet.prod_subnet_1.id, aws_subnet.prod_subnet_2.id]
}