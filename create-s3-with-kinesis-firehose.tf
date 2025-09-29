resource "aws_s3_bucket" "datacenter_stream_bucket" {
  bucket = var.KKE_S3_BUCKET_NAME
}

resource "aws_iam_role" "firehose_sts_role" {
    name = var.KKE_FIREHOSE_ROLE_NAME

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "firehose.amazonaws.com"
        }
      },
    ]
  })
  
}

# resource "aws_iam_role_policy" "firehose_sts_role_policy" {
#   name = var.KKE_FIREHOSE_ROLE_NAME
#   role = aws_iam_role.firehose_sts_role.id

#   # Terraform's "jsonencode" function converts a
#   # Terraform expression result to valid JSON syntax.
#   policy = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Action = [
#           "s3:PutObject*",
#         ]
#         Effect   = "Allow"
#         Resource = "*"
#       },
#     ]
#   })
# }


resource "aws_iam_policy" "firehose_s3_policy" {
  name   = "FirehoseS3Policy"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Action = [
        "s3:PutObject",
        "s3:GetBucketLocation",
        "s3:ListBucket"
      ],
      Resource = [
        aws_s3_bucket.datacenter_stream_bucket.arn,
        "${aws_s3_bucket.datacenter_stream_bucket.arn}/*"
      ]
    }]
  })
}

resource "aws_iam_role_policy_attachment" "firehose_s3_policy_attachment" {
  role       = aws_iam_role.firehose_sts_role.name
  policy_arn = aws_iam_policy.firehose_s3_policy.arn
}


resource "aws_kinesis_firehose_delivery_stream" "datacenter_firehose_stream" {
  name  = var.KKE_FIREHOSE_STREAM_NAME
  destination = "extended_s3"

  extended_s3_configuration {
    role_arn   = aws_iam_role.firehose_sts_role.arn
    bucket_arn = aws_s3_bucket.datacenter_stream_bucket.arn
    buffering_size = 5
    buffering_interval = 300
    compression_format = "UNCOMPRESSED"
    # https://docs.aws.amazon.com/firehose/latest/dev/dynamic-partitioning.html
    processing_configuration {
      enabled = true

      processors {
        type = "AppendDelimiterToRecord"

        parameters {
          parameter_name  = "Delimiter"
          parameter_value = "\n"
        }
}
 }
  }
  depends_on =  [
    aws_iam_role_policy_attachment.firehose_s3_policy_attachment
  ]
}

# variable.tf

variable "KKE_S3_BUCKET_NAME" {
  type = string
  default= "nautilus-stream-bucket-19354"
}

variable "KKE_FIREHOSE_STREAM_NAME" {
  type = string
  default = "nautilus-firehose-stream"
}

variable "KKE_FIREHOSE_ROLE_NAME" {
  type = string
  default = "firehose-sts-role"
}

# outputs.tf

output "kke_firehose_stream_name" {
  value = aws_kinesis_firehose_delivery_stream.datacenter_firehose_stream.name
}

output "kke_s3_bucket_name" {
  value = aws_s3_bucket.datacenter_stream_bucket.bucket
}

output "kke_firehose_role_arn" {
  value = aws_iam_role.firehose_sts_role.arn
}

## Testing

# aws firehose put-record \
#     --delivery-stream-name datacenter-firehose-stream \
#     --record='Data="Hello World"'
