

output "web_sg_id" {
  description = "ID of WordPress security group"
  value       = aws_security_group.wordpress_sg.id
}

output "rds_sg_id" {
  description = "ID of RDS security group"
  value       = aws_security_group.rds_sg.id
}
