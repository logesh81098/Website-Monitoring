#############################################################################################################################
#                                              VPC - Module
#############################################################################################################################

#VPC
resource "aws_vpc" "website-monitoring-vpc" {
  cidr_block = var.vpc-cidr
  enable_dns_hostnames = true
  enable_dns_support = true
  tags = {
    Name = "Website Monitoring VPC"
  }
}

#############################################################################################################################
#                                              VPC - Subnet
#############################################################################################################################


#Public Subnet
resource "aws_subnet" "public-subnet" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  cidr_block = var.public-subnet
  map_public_ip_on_launch = true
  availability_zone = var.availability-zone
  tags = {
    Name = "Website Monitoring Public Subnet"
  }
}


#Private Subnet
resource "aws_subnet" "private-subnet" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  cidr_block = var.private-subnet
  availability_zone = var.availability-zone
  tags = {
    Name = "Website Monitoring Private Subnet"
  }
}


#############################################################################################################################
#                                             VPC - Gateways
#############################################################################################################################


#Internet Gateway
resource "aws_internet_gateway" "internet-gateway" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  tags = {
    Name = "Website Monitoring IGW"
  }
}



#Elastic IP
resource "aws_eip" "elastic-ip" {
  domain = "vpc"
  tags = {
    Name = "Website Monitoring Elastic IP"
  }
}


#NAT Gateway
resource "aws_nat_gateway" "nat-gateway" {
  subnet_id = aws_subnet.public-subnet.id
  allocation_id = aws_eip.elastic-ip.id
  tags = {
    Name = "Website Monitoring NAT Gateway"
  }
}


#############################################################################################################################
#                                           VPC - Route Table
#############################################################################################################################

#Public Route Table
resource "aws_route_table" "public-route-table" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  route {
    gateway_id = aws_internet_gateway.internet-gateway.id
    cidr_block = "0.0.0.0/0"
  }
  tags = {
    Name = "Website Monitoring Public Route Table"
  }
}


#Private Route Table
resource "aws_route_table" "private-route-table" {
  vpc_id = aws_vpc.website-monitoring-vpc.id
  route {
    gateway_id = aws_nat_gateway.nat-gateway.id
    cidr_block = "0.0.0.0/0"
  }
  tags = {
    Name = "Website Monitoring Private Route Table"
  }
}


#############################################################################################################################
#                                           VPC - RT Association
#############################################################################################################################

#Public RT
resource "aws_route_table_association" "public-rt" {
  route_table_id = aws_route_table.public-route-table.id
  subnet_id = aws_subnet.public-subnet.id
}


#Private RT
resource "aws_route_table_association" "private-rt" {
  route_table_id = aws_route_table.private-route-table.id
  subnet_id = aws_subnet.private-subnet.id
}