resource "aws_instance" "web" {

  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  subnet_id = local.subnet_id

  vpc_security_group_ids = [
    local.sg_id
  ]

  tags = {
    Name = "terraform-ec2"
  }

}