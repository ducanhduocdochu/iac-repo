# đọc VPC có sẵn

data "aws_vpc" "existing" {
  count = var.use_existing_vpc ? 1 : 0
  id    = var.existing_vpc_id
}

# đọc subnet có sẵn

data "aws_subnet" "existing" {
  count = var.use_existing_vpc ? 1 : 0
  id    = var.existing_subnet_id
}

# lấy AMI ubuntu

data "aws_ami" "ubuntu" {

  most_recent = true

  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

}