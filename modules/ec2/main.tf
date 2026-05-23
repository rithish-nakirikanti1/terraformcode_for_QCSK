resource "aws_instance" "main" {
  ami                    = "ami-0f58b397bc5c1f2e8"
  instance_type          = "t3.small"

  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group]

  key_name = var.key_name

  tags = {
    Name = var.instance_name
  }
}