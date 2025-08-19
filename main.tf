# Generate a short random suffix so the bucket name is globally unique
resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

# (Safer/easier destroys for this assignment)
# force_destroy lets 'terraform destroy' delete the bucket even if it has objects.
resource "aws_s3_bucket" "bucket" {
  bucket        = lower("${var.bucket_prefix}-${random_string.suffix.result}")
  force_destroy = true

  tags = {
    Project = "tf-ec2-s3-assignment"
  }
}

# Get the latest Amazon Linux 2023 AMI via SSM Parameter (no hard-coded AMI!)
data "aws_ssm_parameter" "al2023_ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-6.1-x86_64"
}

# Minimal EC2 instance in the default VPC/subnet.
# We set a public IP so you can see it easily in the console.
resource "aws_instance" "ec2" {
  ami                         = data.aws_ssm_parameter.al2023_ami.value
  instance_type               = "t2.micro"
  associate_public_ip_address = true

  tags = {
    Name    = "tf-ec2-demo"
    Project = "tf-ec2-s3-assignment"
  }
}

