resource "aws_s3_bucket" "cicd_demo" {
   bucket = "terraform-cicd-demo-2026-ppsa"

  tags = {
    Name        = "Terraform CI/CD Demo"
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}

output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.cicd_demo.bucket
}