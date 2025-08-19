variable "bucket_prefix" {
  description = "Prefix for S3 bucket (lowercase letters, numbers, hyphens only)"
  type        = string
  default     = "tf-demo-bucket"
}
