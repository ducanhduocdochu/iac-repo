locals {

  vpc_id = var.use_existing_vpc ?
    data.aws_vpc.existing[0].id :
    aws_vpc.main[0].id

  subnet_id = var.use_existing_vpc ?
    data.aws_subnet.existing[0].id :
    aws_subnet.public[0].id

  sg_id = var.use_existing_sg ?
    var.existing_sg_id :
    aws_security_group.web[0].id

}