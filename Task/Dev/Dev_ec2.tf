resource "aws_instance" "harishec2_2" {
  ami           = var.ami_name
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = aws_subnet.Dev_subnet_1.id
  security_groups = [aws_security_group.Dev_sg.name]
  tags = {
    Name = "Harishtag_2"
  }
}