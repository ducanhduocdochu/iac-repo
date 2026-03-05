resource "aws_vpc" "main" {

  count = var.use_existing_vpc ? 0 : 1

  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true

  tags = {
    Name = "terraform-vpc"
  }

}

resource "aws_internet_gateway" "igw" {

  count = var.use_existing_vpc ? 0 : 1

  vpc_id = aws_vpc.main[0].id
}

resource "aws_subnet" "public" {

  count = var.use_existing_vpc ? 0 : 1

  vpc_id = aws_vpc.main[0].id

  cidr_block = var.public_subnet_cidr

  map_public_ip_on_launch = true

}