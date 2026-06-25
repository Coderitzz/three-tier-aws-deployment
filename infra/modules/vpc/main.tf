resource "aws_vpc" "vpc1" {
	cidr_block =var.cidr_block
}

resource "aws_subnet" "subnet1" {
	vpc_id = aws_vpc.vpc1.id
	cidr_block = var.subnet_id1
	map_public_ip_on_launch = true
}

resource "aws_subnet" "subnet2" {
        vpc_id = aws_vpc.vpc1.id
	cidr_block = var.subnet_id2
}

resource "aws_internet_gateway" "igw" {
	vpc_id = aws_vpc.vpc1.id
}

resource "aws_eip" "nat" {
  domain = "vpc"
}

resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.subnet1.id

  tags = {
    Name = "main-nat"
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.vpc1.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main.id
  }

  tags = {
    Name = "private-rt"
  }
}

resource "aws_route_table" "rt1" {
	vpc_id = aws_vpc.vpc1.id
	route {
	    cidr_block = "0.0.0.0/0"
            gateway_id = aws_internet_gateway.igw.id
            }
}

resource "aws_route_table_association" "srt1" {
	subnet_id = aws_subnet.subnet1.id
	route_table_id = aws_route_table.rt1.id
}

resource "aws_route_table_association" "private" {
  subnet_id      = aws_subnet.subnet2.id
  route_table_id = aws_route_table.private.id
}
