resource "aws_vpc" "main" {

  cidr_block = var.vpc_cidr

  enable_dns_support = true
  enable_dns_hostnames = true


  tags = {
    Name = "${var.environment}-vpc"
  }
}



resource "aws_internet_gateway" "igw" {

  vpc_id = aws_vpc.main.id


  tags = {
    Name = "${var.environment}-igw"
  }
}



resource "aws_subnet" "public1" {

  vpc_id = aws_vpc.main.id

  cidr_block = "10.0.1.0/24"

  availability_zone = "${var.region}a"

  map_public_ip_on_launch = true

}



resource "aws_subnet" "public2" {

  vpc_id = aws_vpc.main.id

  cidr_block = "10.0.2.0/24"

  availability_zone = "${var.region}b"

  map_public_ip_on_launch = true

}



resource "aws_subnet" "private1" {

  vpc_id = aws_vpc.main.id

  cidr_block = "10.0.3.0/24"

  availability_zone = "${var.region}a"

}



resource "aws_subnet" "private2" {

  vpc_id = aws_vpc.main.id

  cidr_block = "10.0.4.0/24"

  availability_zone = "${var.region}b"

}