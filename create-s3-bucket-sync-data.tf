resource "aws_s3_bucket" "wordpress_bucket" {
  bucket = "datacenter-s3-23548"
}

resource "aws_s3_bucket_acl" "wordpress_bucket_acl" {
  bucket = aws_s3_bucket.wordpress_bucket.id
  acl    = "private"
}

resource "aws_s3_bucket" "datacenter_sync" {
  bucket = var.KKE_BUCKET
}

resource "aws_s3_bucket_acl" "datacenter_sync_acl" {
  bucket = aws_s3_bucket.datacenter_sync.id
  acl    = "private"
}


## Used this code only, if we want to copy multiple objects from local to new s3 buckets
resource "null_resource" "sync_s3_data" {
  depends_on = [aws_s3_bucket.datacenter_sync]

  provisioner "local-exec" {
    command = <<EOT
      aws s3 sync s3://datacenter-s3-23548 s3://${var.KKE_BUCKET} --exact-timestamps
    EOT
  }
}


variable "KKE_BUCKET" {
type = string
default = "datacenter-sync-17240"
}

output "new_kke_bucket_name" {
  value = aws_s3_bucket.datacenter_sync.id
}

output "new_kke_bucket_acl" {
  value = aws_s3_bucket_acl.datacenter_sync_acl.acl
}