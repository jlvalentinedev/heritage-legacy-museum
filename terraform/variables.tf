
variable "aws_region" {
  description = "AWS region for the museum"
  type        = string
  default     = "us-east-2"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Name of the museum project"
  type        = string
  default     = "The Heritage & Legacy Museum"
}
