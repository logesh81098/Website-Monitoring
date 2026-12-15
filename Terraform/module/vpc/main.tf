###############################################################################################################################
#                                               VPC Module
###############################################################################################################################

#VPC
resource "aws_vpc" "website-monitoring-vpc" {
  cidr_block = var.vpc-cidr
  enable_dns_hostnames = true
  enable_dns_support = true
  tags = {
    Name = "Website Monitoring VPC"
  }
}


###############################################################################################################################
#                                               VPC - Subnet
###############################################################################################################################

#Public Subnet
resource "aws_subnet" "public-subnet" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  cidr_block = var.public-subnet-cidr
  availability_zone = var.az
  map_public_ip_on_launch = true
  tags = {
    Name = "Website Monitoring Public Subnet"
  }
}


#Private Subnet
resource "aws_subnet" "private-subnet" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  cidr_block = var.private-subnet-cidr
  availability_zone = var.az
  count = var.private-infra-toggle ? 1:0
  tags = {
    Name = "Website Monitoring Private Subnet"
  }
}


###############################################################################################################################
#                                              VPC - Gateways
###############################################################################################################################

#Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  tags = {
    Name = "Website Monitoring IGW"
  }
}


#Elastic IP for NAT Gateway
resource "aws_eip" "eip" {
  count = var.private-infra-toggle ? 1:0
  domain = "vpc"
  tags = {
    Name = "Website Monitoring EIP"
  }
}


#NAT Gateway
resource "aws_nat_gateway" "nat-gateway" {
  count = var.private-infra-toggle ? 1:0
  allocation_id = aws_eip.eip[count.index].id
  subnet_id = aws_subnet.public-subnet.id
  tags = {
    Name = "Website Monitoring NAT Gateway"
  }
}

###############################################################################################################################
#                                              VPC - Route Table
###############################################################################################################################

#Public Route Table
resource "aws_route_table" "public-route-table" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  route{
    gateway_id = aws_internet_gateway.igw.id
    cidr_block = "0.0.0.0/0"
  }
  tags = {
    Name = "Website Monitoring Public Route Table"
  }
}


#Private Route Table
resource "aws_route_table" "private-route-table" {
  count = var.private-infra-toggle ? 1:0
  vpc_id = aws_vpc.website-monitoring-vpc.id
  route{
    gateway_id = aws_nat_gateway.nat-gateway[count.index].id
    cidr_block = "0.0.0.0/0"
  }
}


###############################################################################################################################
#                                           VPC - Route Table Assciation
###############################################################################################################################

#Public Route Table Association
resource "aws_route_table_association" "public" {
  route_table_id = aws_route_table.public-route-table.id
  subnet_id = aws_subnet.public-subnet.id
}


#Private Route Table Association
resource "aws_route_table_association" "private" {
  count = var.private-infra-toggle ? 1:0
  route_table_id = aws_route_table.private-route-table[count.index].id
  subnet_id = aws_subnet.private-subnet[count.index].id
}