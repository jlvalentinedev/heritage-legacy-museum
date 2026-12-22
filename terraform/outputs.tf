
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
