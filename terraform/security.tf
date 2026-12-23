
# Security Group Configuration
# The Heritage & Legacy Museum

resource "aws_security_group" "museum_web_sg" {
  name        = "heritage-legacy-museum-sg"
  description = "Allow public web traffic and outbound connections"
  vpc_id      = aws_vpc.museum_vpc.id

  # Allow HTTP traffic
  ingress {
    description = "Allow HTTP traffic"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow HTTPS traffic
  ingress {
    description = "Allow HTTPS traffic"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "heritage-legacy-museum-security-group"
    Environment = var.environment
  }
}

