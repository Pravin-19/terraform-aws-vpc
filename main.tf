resource "aws_vpc" "vpc" {
  for_each = var.vpc_configs
  cidr_block = each.value.cidr_block
  enable_dns_hostnames = each.value.enable_dns_hostnames
  enable_dns_support =  each.value.enable_dns_support
  
  tags = each.value.tags 
}

#Creating Public Subnet
resource "aws_subnet" "public_demo_subnet_1" {
  depends_on = [
    aws_vpc.demo_vpc
  ]
  vpc_id            = aws_vpc.demo_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"


  tags = {
    Name = "public_subnet_1"
  }
}
