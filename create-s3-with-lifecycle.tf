resource "aws_s3_bucket" "datacenter" {
  bucket = "devops-lifecycle-10364"
  
}

resource "aws_s3_bucket_lifecycle_configuration" "datacenter-lifecycle-rule" {
  bucket = aws_s3_bucket.datacenter.id
   rule {
    id     = "devops-lifecycle-rule"
    status = "Enabled"

    filter {
      prefix = ""
    }
   transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }
    expiration {
      days = 365
    }
   }
}

resource "aws_s3_bucket_versioning" "datacenter-versioning" {
  bucket = aws_s3_bucket.datacenter.id
  versioning_configuration {
    status = "Enabled"
  }
}

output "KKE_bucket_name" {
  value = aws_s3_bucket.datacenter.id
}