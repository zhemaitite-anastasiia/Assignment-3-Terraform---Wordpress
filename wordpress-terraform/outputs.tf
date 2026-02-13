output "db_endpoint" {
  description = "RDS endpoint for WordPress"
  value       = module.rds.db_endpoint
}

output "ec2_public_ip" {
  description = "Public IP of WordPress EC2"
  value       = module.ec2.ec2_public_ip
}
