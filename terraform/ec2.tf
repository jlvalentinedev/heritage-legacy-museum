
# EC2 Instance Configuration
# The Heritage & Legacy Museum

# Retrieve the latest Ubuntu 24.04 LTS AMI
data "aws_ssm_parameter" "ubuntu_ami" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

# Create the museum web server
resource "aws_instance" "museum_server" {
  ami                    = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type          = "t3.micro"
  iam_instance_profile = aws_iam_instance_profile.museum_instance_profile.name
  subnet_id              = aws_subnet.museum_public_subnet.id
  vpc_security_group_ids = [aws_security_group.museum_web_sg.id]

  user_data = file("${path.module}/user_data.sh")

  associate_public_ip_address = true

  tags = {
    Name        = "heritage-legacy-museum-server"
    Environment = var.environment
  }
}
