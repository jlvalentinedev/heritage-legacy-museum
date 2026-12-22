# Route Table Configuration
# The Heritage & Legacy Museum

resource "aws_route_table" "museum_public_route_table" {
  vpc_id = aws_vpc.museum_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.museum_igw.id
  }

  tags = {
    Name        = "heritage-legacy-museum-public-route-table"
    Environment = var.environment
  }
}
