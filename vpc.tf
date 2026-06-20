resource "aws_vpc" "my_vpc" {
  cidr_block = var.aws_vpc.cidr_block
  tags = {
    Name = var.aws_vpc.name
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "My-route-public"
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "My-route-private"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "My-IGW"
  }
}

resource "aws_route" "pub_route" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
  depends_on             = [aws_internet_gateway.igw]
}

resource "aws_subnet" "public_sub" {
  count                   = length(var.pub_subnet)
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.pub_subnet[count.index].cidr_block
  availability_zone       = var.pub_subnet[count.index].availability_zone
  map_public_ip_on_launch = var.pub_subnet[count.index].map_public_ip_on_launch
  tags = {
    Name = var.pub_subnet[count.index].name
  }
}
resource "aws_subnet" "private_sub" {
  vpc_id                  = aws_vpc.my_vpc.id
  count                   = length(var.private_sub)
  cidr_block              = var.private_sub[count.index].cidr_block
  availability_zone       = var.private_sub[count.index].availability_zone
  map_public_ip_on_launch = var.private_sub[count.index].map_public_ip_on_launch
  tags = {
    Name = var.private_sub[count.index].name
  }
}

resource "aws_route_table_association" "public" {
  count          = length(var.pub_subnet)
  subnet_id      = aws_subnet.public_sub[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
  count          = length(var.private_sub)
  subnet_id      = aws_subnet.private_sub[count.index].id
  route_table_id = aws_route_table.private.id
}

resource "aws_eip" "my_eip" {
  domain = "vpc"
}

resource "aws_nat_gateway" "private_subnet_nat" {
  allocation_id = aws_eip.my_eip.id
  subnet_id     = aws_subnet.public_sub[0].id
  depends_on    = [aws_internet_gateway.igw]
  tags = {
    Name = "Private-NAT"
  }
}

resource "aws_route" "nat_route" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.private_subnet_nat.id
}
  