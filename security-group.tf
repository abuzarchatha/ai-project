resource "aws_security_group" "instance_sg" {
  name   = "${local.name_prefix}-sg"
  vpc_id = aws_vpc.this.id

  description = "Allow SSH from my IP and HTTP from anywhere"

  ingress {
    description = "SSH from my IP (variable my_ip - must be CIDR)"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  ingress {
    description = "HTTP from anywhere"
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

  tags = merge(local.common_tags, { Name = "${local.name_prefix}-sg" })
}
