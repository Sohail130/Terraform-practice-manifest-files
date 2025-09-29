resource "aws_s3_bucket" "nautilus-s3-14412" {
  bucket = "datacenter-s3-18424"
#   acl = "public-read"

}

resource "aws_s3_bucket_acl" "nautilus-s3-14412_acl" {
  bucket = aws_s3_bucket.nautilus-s3-14412.id
  acl = "public-read"
}

## Since 2023, Amazon S3 has "Block Public Access" settings enabled by default on new buckets.
## That means even though you set acl = "public-read", public access is still blocked at the account/bucket level unless you explicitly disable the block.

resource "aws_s3_bucket_public_access_block" "nautilus_block" {
  bucket = aws_s3_bucket.nautilus-s3-14412.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}