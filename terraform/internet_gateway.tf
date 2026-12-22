# Internet Gateway Configuration
# The Heritage & Legacy Museum

resource "aws_internet_gateway" "museum_igw" {
  vpc_id = aws_vpc.museum_vpc.id

  tags = {
    Name        = "heritage-legacy-museum-igw"
    Environment = var.environment
  }
}
