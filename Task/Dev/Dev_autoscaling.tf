resource "aws_launch_template" "Dev_launch_template" {
  name_prefix   = "Dev-launch-template-"
  image_id      = var.ami_name
  instance_type = var.instance_type
  key_name      = var.key_name


  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.Dev_sg.id]
  }

  lifecycle {
    create_before_destroy = true
  }
  
}

resource "aws_autoscaling_group" "Dev_autoscaling_group" {
  name_prefix      = "Dev-asg-"
  launch_template {
    id      = aws_launch_template.Dev_launch_template.id
    version = "$Latest"
  }
  min_size         = 2
  max_size         = 4
  desired_capacity = 2
  vpc_zone_identifier = [aws_subnet.Dev_subnet_1.id, aws_subnet.Dev_subnet_2.id]
}