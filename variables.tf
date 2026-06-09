variable "aws_region" {
  description = "AWS region — Mumbai free tier ke liye best"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project ka naam — sabhi resources pe lagega"
  type        = string
  default     = "devops-portfolio"
}

variable "owner_name" {
  description = "Tera naam — tagging ke liye"
  type        = string
  default     = "your-name"
}

variable "environment" {
  description = "dev / staging / prod"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "VPC ka IP range"
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "EC2 type — t2.micro free tier mein aata hai"
  type        = string
  default     = "t2.micro"
}

variable "your_ip_cidr" {
  description = "Sirf tera IP SSH access ke liye — 'curl ifconfig.me' se apna IP nikalo"
  type        = string
  # Example: "103.x.x.x/32"
}
