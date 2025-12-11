resource "aws_vpc" "my_vpc" {
  cidr_block = "YOUR_VPC_CIDR_HERE" # e.g., 10.x.x.x/16
  enable_dns_hostnames = true
  enable_dns_support = true
}


resource "aws_subnet" "subnet_a" {
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = "YOUR_PUBLIC_SUBNET_CIDR_HERE" # e.g., 10.x.x.x/24
  availability_zone = "ap-south-1a"
  map_public_ip_on_launch = true
}


resource "aws_subnet" "subnet_b" {
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = "YOUR_PRIVATE_SUBNET_CIDR_HERE" # e.g., 10.x.x.x/24
  availability_zone = "ap-south-1b"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.my_vpc.id

}