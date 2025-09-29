resource "aws_s3_bucket" "nautilus_s3" {
  bucket = var.KKE_BUCKET_NAME
  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_s3_bucket_acl" "nautilus_s3_acl" {
  bucket = aws_s3_bucket.nautilus_s3.id
  acl = "private"
}

variable "KKE_BUCKET_NAME" {
  default = string
}



output "s3_bucket_name" {
  value = aws_s3_bucket.nautilus_s3.id
}
