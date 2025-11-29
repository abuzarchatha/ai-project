data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

resource "aws_instance" "web" {
  ami                         = data.aws_ami.amazon_linux_2.id
  instance_type               = var.instance_type
  key_name                    = var.key_name
  subnet_id                   = aws_subnet.public["0"].id
  associate_public_ip_address = var.enable_public_ip
  vpc_security_group_ids      = [aws_security_group.instance_sg.id]
  user_data                   = file("${path.module}/user-data.sh")

  tags = merge(local.common_tags, { Name = "${local.name_prefix}-web" })
}
