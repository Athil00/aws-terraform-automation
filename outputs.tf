
output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.networking.vpc_id
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = module.compute.instance_id
}

output "elastic_ip" {
  description = "Public Elastic IP of the EC2 instance"
  value       = module.compute.elastic_ip
}

output "application_url" {
  description = "URL of the deployed web application"
  value       = "http://${module.compute.elastic_ip}"
}

output "s3_bucket_name" {
  description = "Name of the project S3 bucket"
  value       = aws_s3_bucket.project_bucket.bucket
}
