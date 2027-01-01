

# Outputs for The Heritage & Legacy Museum

output "project_name" {
  description = "Name of the museum project"
  value       = var.project_name
}

output "aws_region" {
  description = "AWS region where the infrastructure is deployed"
  value       = var.aws_region
}

output "environment" {
  description = "Deployment environment"
  value       = var.environment
}

output "museum_server_public_ip" {
  description = "Public IP address of the museum server"
  value       = aws_instance.museum_server.public_ip
}

output "museum_server_public_dns" {
  description = "Public DNS name of the museum server"
  value       = aws_instance.museum_server.public_dns
}
