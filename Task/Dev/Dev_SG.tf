resource "aws_security_group" "Dev_sg" {
  name        = "Dev_sg"
  description = "Security group for development environment"
  vpc_id      = aws_vpc.Dev_vpc.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}
