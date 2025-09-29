resource "aws_kinesis_stream" "nautilus_dev_stream" {
  name = var.KKE_KINESIS_STREAM_NAME
  shard_count = 1
  retention_period = 24

  tags = {
    Environment = var.KKE_ENVIRONMENT
    Purpose = "Stream ingestion"
  }

   lifecycle {
    ignore_changes = [tags_all]
  }

  provisioner "local-exec" {
    command = "echo 'Kinesis Stream ${var.KKE_KINESIS_STREAM_NAME} created' >> /home/bob/terraform/kinesis_creation.log"
  }
}

resource "aws_s3_bucket" "nautilus_dev_24709_bucket" {
  bucket = var.KKE_S3_BUCKET_NAME
    tags = {
    Environment = var.KKE_ENVIRONMENT
    Owner = "datacenter"
  }
 provisioner "local-exec" {
    command = "echo 'S3 Bucket ${var.KKE_S3_BUCKET_NAME} created' >> /home/bob/terraform/s3_creation.log"
  }

}

data "aws_caller_identity" "current" {}

resource "null_resource" "caller_identity_log" {
  provisioner "local-exec" {
    command = "echo 'Logged in as account ID: ${data.aws_caller_identity.current.account_id}' >> /home/bob/terraform/account_identity.log"
  }
}

output "kke_caller_identity_account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "kke_kinesis_stream_name" {
  value = aws_kinesis_stream.nautilus_dev_stream.name
}

output "kke_s3_bucket_name" {
  value = aws_s3_bucket.nautilus_dev_24709_bucket.bucket
}

#terraform.tfvars
# KKE_ENVIRONMENT = "dev"
# KKE_KINESIS_STREAM_NAME ="nautilus-dev-stream"
# KKE_S3_BUCKET_NAME = "nautilus-dev-11482"

variable "KKE_ENVIRONMENT" {
  type = string
}

variable "KKE_KINESIS_STREAM_NAME" {
  type = string
}

variable "KKE_S3_BUCKET_NAME" {
  type = string
}