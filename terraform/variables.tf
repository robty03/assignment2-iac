variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-west-1"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_a_cidr" {
  description = "CIDR block for Subnet A"
  type        = string
  default     = "10.10.1.0/24"
}

variable "subnet_b_cidr" {
  description = "CIDR block for Subnet B"
  type        = string
  default     = "10.10.2.0/24"
}

variable "az_a" {
  description = "Availability Zone for Subnet A"
  type        = string
  default     = "eu-west-1a"
}

variable "az_b" {
  description = "Availability Zone for Subnet B"
  type        = string
  default     = "eu-west-1b"
}

variable "key_name" {
  description = "AWS key pair name"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}