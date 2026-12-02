
output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

output "elastic_ip" {
  description = "Public Elastic IP of the EC2 instance"
  value       = aws_eip.web.public_ip
}
