variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project Name"
  type        = string
  default     = "E-Cart"
}

variable "vpc_cidr" {
  description = "VPC CIDR Block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Public Subnet CIDR"
  type        = string
  default     = "10.0.1.0/24"
}

variable "environment" {
  description = "Environment Name"
  type        = string
  default     = "Dev"
}

variable "instance_type" {
  description = "EC2 instance type for the web host"
  type        = string
  default     = "t3.micro"
}
