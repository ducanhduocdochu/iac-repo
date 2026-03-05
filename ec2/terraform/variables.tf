variable "aws_region" {
  type    = string
  default = "ap-southeast-1"
}

variable "instance_type" {
  type    = string
  default = "c7i-flex.large"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
}

# dùng VPC có sẵn
variable "use_existing_vpc" {
  type    = bool
  default = true
}

variable "existing_vpc_id" {
  type    = string
  default = ""
}

variable "existing_subnet_id" {
  type    = string
  default = ""
}

# dùng SG có sẵn
variable "use_existing_sg" {
  type    = bool
  default = false
}

variable "existing_sg_id" {
  type    = string
  default = ""
}