
# Network Configuration
# The Heritage & Legacy Museum

resource "aws_vpc" "museum_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "heritage-legacy-museum-vpc"
    Environment = var.environment
  }
}
