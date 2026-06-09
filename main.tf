terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Remote backend — S3 mein state store hogi (step 2 mein enable karo)
  # Pehle backend.tf se S3 bucket banao, phir is block ko uncomment karo
  # backend "s3" {
  #   bucket = "your-name-terraform-state-bucket"
  #   key    = "devops-portfolio/terraform.tfstate"
  #   region = "ap-south-1"
  #   encrypt = true
  # }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "devops-portfolio"
      ManagedBy   = "terraform"
      Owner       = var.owner_name
      Environment = var.environment
    }
  }
}

# ─── Networking ───────────────────────────────────────────
module "networking" {
  source = "./modules/networking"

  project_name = var.project_name
  environment  = var.environment
  vpc_cidr     = var.vpc_cidr
  aws_region   = var.aws_region
}

# ─── EC2 + App ────────────────────────────────────────────
module "ec2" {
  source = "./modules/ec2"

  project_name      = var.project_name
  environment       = var.environment
  instance_type     = var.instance_type
  vpc_id            = module.networking.vpc_id
  public_subnet_id  = module.networking.public_subnet_id
  your_ip_cidr      = var.your_ip_cidr
}
