resource "aws_instance" "server" {
  ami = var.ami_id
  instance_type = var.instance_type
  subnet_id = var.subnet_id
  key_name  = "devops-key"
  vpc_security_group_ids = [
    var.sg_id
  ]

  tags = {
    Name = var.name
  }
}

