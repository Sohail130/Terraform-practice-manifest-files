resource "aws_s3_bucket" "s3_ran_bucket" {
  bucket = "datacenter-s3-27576"
  #  acl    = "private"

  tags = {
    Name        = "datacenter-s3-27576"
  }
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.s3_ran_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}