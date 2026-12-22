
# Subnet Configuration
# The Heritage & Legacy Museum

resource "aws_subnet" "museum_public_subnet" {
  vpc_id                  = aws_vpc.museum_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-2a"
  map_public_ip_on_launch = true

  tags = {
    Name        = "heritage-legacy-museum-public-subnet"
    Environment = var.environment
  }
}
