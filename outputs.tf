output "instance_public_ip" {
  description = "EC2 instance ka public IP — browser mein kholne ke liye"
  value       = module.ec2.public_ip
}

output "app_url" {
  description = "Docker app yahan chalega"
  value       = "http://${module.ec2.public_ip}:3000"
}

output "ssh_command" {
  description = "Copy-paste karke SSH karo"
  value       = "ssh -i ~/.ssh/${var.project_name}-key.pem ubuntu@${module.ec2.public_ip}"
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}
