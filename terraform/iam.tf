
# IAM Role Configuration
# The Heritage & Legacy Museum

# Allow EC2 to assume this IAM role
resource "aws_iam_role" "museum_ssm_role" {
  name = "heritage-legacy-museum-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Action = "sts:AssumeRole"

        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name        = "heritage-legacy-museum-ssm-role"
    Environment = var.environment
  }
}

# Attach AWS managed SSM permissions to the IAM role
resource "aws_iam_role_policy_attachment" "museum_ssm_policy" {
  role       = aws_iam_role.museum_ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Create an instance profile for EC2
resource "aws_iam_instance_profile" "museum_instance_profile" {
  name = "heritage-legacy-museum-instance-profile"
  role = aws_iam_role.museum_ssm_role.name
}
