module "vpcs" {
  source = "./modules/vpc"
  vpc_configs = var.vpc_configs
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
