# EC2 Instance Configuration
# The Heritage & Legacy Museum

resource "aws_instance" "museum_server" {
  ami                    = "REPLACE_WITH_UBUNTU_AMI_ID"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.museum_public_subnet.id
  vpc_security_group_ids = [aws_security_group.museum_web_sg.id]

  associate_public_ip_address = true

  tags = {
    Name        = "heritage-legacy-museum-server"
    Environment = var.environment
  }
}
