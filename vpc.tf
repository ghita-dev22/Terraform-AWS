# Create a default VPC
resource "aws_vpc" "default" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  
  tags = {
    Name = "WordPress-VPC"
  }
}

# Create a subnet for EC2 in AZ(1)
resource "aws_subnet" "subnet_a" {
  vpc_id                  = aws_vpc.default.id
  cidr_block              = var.subnet_cidrs["public_subnet_a"]
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = true  # This makes it a public subnet
  
  tags = {
    Name = "WordPress-Public-Subnet"
  }
}

# Subnet for RDS AZ(2)
resource "aws_subnet" "subnet_b" {
  vpc_id                  = aws_vpc.default.id
  cidr_block              = var.subnet_cidrs["private_subnet_b"]
  availability_zone       = "${var.aws_region}b"
  map_public_ip_on_launch = false  # This makes it a private subnet
  
  tags = {
    Name = "WordPress-Private-Subnet-1"
  }
}

# Another subnet for RDS AZ(3)
resource "aws_subnet" "subnet_c" {
  vpc_id                  = aws_vpc.default.id
  cidr_block              = var.subnet_cidrs["private_subnet_c"]
  availability_zone       = "${var.aws_region}c"
  map_public_ip_on_launch = false
  
  tags = {
    Name = "WordPress-Private-Subnet-2"
  }
}

# Create an Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.default.id

  tags = {
    Name = "WordPress-IGW"
  }
}

# Create a public route table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.default.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "WordPress-Public-RT"
  }
}

# Associate the public route table with the public subnet
resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.subnet_a.id
  route_table_id = aws_route_table.public.id
}

