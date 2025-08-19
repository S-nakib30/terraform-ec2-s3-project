output "s3_bucket_name" {
  value       = aws_s3_bucket.bucket.bucket
  description = "Created S3 bucket name"
}

output "ec2_instance_id" {
  value       = aws_instance.ec2.id
  description = "EC2 instance ID"
}

output "ec2_public_ip" {
  value       = aws_instance.ec2.public_ip
  description = "Public IP of EC2 (if assigned by subnet)"
}

