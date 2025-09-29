resource "aws_instance" "xfusion-ec2-t1q2" {
 ami = "ami-0c101f26f147fa7fd" 
 instance_type = "t2.micro"
 key_name = "datacenter-kp-t1q2"
 tags = {

    Name = "datacenter-ec2-t1q2"
 }
}

resource "tls_private_key" "nautilus-key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}


resource "aws_key_pair" "nautilus-kp" {
  key_name   = "datacenter-kp-t1q1"
  public_key = tls_private_key.nautilus-key.public_key_openssh
  
}

resource "local_file" "foo" {
    filename = "/home/bob/datacenter-kp-t1q1.pem"
    content = tls_private_key.nautilus-key.private_key_pem
    file_permission      = "0600"
}

resource "aws_iam_user_policy_attachment" "test-attach" {
  user       = aws_iam_user.user.name
  policy_arn = aws_iam_policy.policy.arn
}

resource "aws_iam_policy" "iampolicy_jim_t2q4" {
  name = var.KKE_iampolicy
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "ec2:Describe*",
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}

variable "KKE_iampolicy" {
  type = string
  default = "iampolicy_jim_t2q4"
}


resource "aws_iam_user" "iamuser_ammar_t2q1" {
  name = "iamuser_ammar_t2q1"
}


resource "aws_secretsmanager_secret" "datacenter-secret-t3q3" {
  name = "datacenter-secret-t3q3"
}

resource "aws_secretsmanager_secret_version" "datacenter-secret-t3q3-secret" {
  secret_id     = aws_secretsmanager_secret.datacenter-secret-t3q3.id
   secret_string = jsonencode({
    username = "admin"
    password = "Namin123"
  })
}








resource "aws_kinesis_stream" "xfusion-stream-t3q2" {
  name = "xfusion-stream-t3q2"
  shard_count      = 1
  retention_period = 48

  shard_level_metrics = [
    "IncomingBytes",
    "OutgoingBytes",
  ]

  stream_mode_details {
    stream_mode = "PROVISIONED"
  }
}


resource "aws_dynamodb_table" "xfusion-users-t3q1" {
  name = "datacenter-users-t3q1"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "datacenter_id_t3q1"

  attribute {
    name = "datacenter_id_t3q1"
    type = "S"
  }

}


resource "aws_s3_bucket" "xfusion-s3-14531-t4q2" {
  bucket = "datacenter-s3-30151-t4q2"

}

resource "aws_s3_bucket_acl" "xfusion-s3-14531-t4q2-acl" {
  bucket = aws_s3_bucket.xfusion-s3-14531-t4q2.id
  acl = "public-read"
}

resource "aws_s3_bucket_public_access_block" "example" {
  bucket = aws_s3_bucket.xfusion-s3-14531-t4q2.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}


resource "aws_s3_bucket" "datacenter-s3-30151-t4q1" {
  bucket = "datacenter-s3-30151-t4q1"

}

resource "aws_s3_bucket_acl" "datacenter-s3-30151-t4q1-acl" {
  bucket = aws_s3_bucket.datacenter-s3-30151-t4q1.id
  acl = "private"
}

resource "aws_vpc" "xfusion-vpc-t5q1" {
cidr_block = "192.168.0.0/24"
tags = {
    Name = "datacenter-vpc-t5q2"
  }
  
}

resource "aws_vpc" "xfusion-vpc-t5q1" {
cidr_block = "192.168.0.0/24"
tags = {
    Name = "datacenter-vpc-t5q3"
  }
assign_generated_ipv6_cidr_block = true
  
  
}