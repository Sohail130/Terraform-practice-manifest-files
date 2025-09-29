# Module Structure: /home/bob/terraform/modules/s3-static-site/
resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name

  tags = {
    Project = "StaticWeb"
  }
}

resource "aws_s3_bucket_website_configuration" "this" {
  bucket = aws_s3_bucket.this.id

  index_document {
    suffix = var.index_document
  }
}

resource "aws_s3_bucket_policy" "public_policy" {
  bucket = aws_s3_bucket.this.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Principal = "*",
        Action   = ["s3:GetObject"],
        Resource = "${aws_s3_bucket.this.arn}/*"
      }
    ]
  })
}

variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

variable "index_document" {
  description = "Index document for the static website"
  type        = string
}

output "website_url" {
  description = "S3 static website URL"
  value       = "http://aws:4566/${var.bucket_name}/${var.index_document}"
}

output "bucket_name" {
  description = "The name of the S3 bucket"
  value       = aws_s3_bucket.this.bucket
}


# Root Terraform Files (/home/bob/terraform/)

# provider "aws" {
#   region                      = "us-east-1"
#   access_key                  = "mock"
#   secret_key                  = "mock"
#   s3_force_path_style         = true
#   skip_credentials_validation = true
#   skip_metadata_api_check     = true
#   endpoints {
#     s3 = "http://aws:4566"
#   }
# }

#Note: By default, only values defined in the module’s outputs.tf can be referenced from the root.

module "s3_static_site" {
  source         = "./modules/s3-static-site"
  bucket_name    = "nautilus-web-31172"
  index_document = "index.html"
}

# Upload index.html file
resource "aws_s3_object" "index_file" {
  bucket = module.s3_static_site.bucket_name
  key    = "index.html"
  source = "${path.module}/index.html"
  acl    = "public-read"
  content_type = "text/html"
}

# outputs.tf 
output "website_url" {
  value = module.s3_static_site.website_url
}

