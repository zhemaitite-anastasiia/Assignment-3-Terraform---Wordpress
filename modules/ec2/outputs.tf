output "ec2_public_ip" {
  value = aws_instance.wordpress.public_ip
}

output "ec2_id" {
  value = aws_instance.wordpress.id
}
