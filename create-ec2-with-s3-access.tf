resource "aws_instance" "devops-ec2" {
    ami = data.aws_ami.amazon_linux.id
    instance_type = "t2.micro"
    # key_name = aws_key_pair.devops-kp.key_name

   tags = {
    Name = "xfusion-ec2"
  }

 iam_instance_profile = aws_iam_instance_profile.instance_profile.name

}

resource "aws_s3_bucket" "my_bucket" {
  bucket = var.KKE_BUCKET_NAME 
  }

resource "aws_s3_bucket_acl" "wordpress_bucket_acl" {
  bucket = aws_s3_bucket.my_bucket.id
  acl    = "private"
}

resource "aws_iam_policy" "policy" {
  name        = var.KKE_POLICY_NAME
#   path        = "/"
#   description = "My test policy"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = ["s3:PutObject"],
        Effect   = "Allow",
        Resource = "arn:aws:s3:::${var.KKE_BUCKET_NAME}/*"
      }
    ]
  })
}

resource "aws_iam_role" "role" {
  name               = var.KKE_ROLE_NAME
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow",
        Principal = { Service = "ec2.amazonaws.com" },
        Action    = "sts:AssumeRole"
      }
    ]
  })
}

# Attach the policy to the role
resource "aws_iam_role_policy_attachment" "role_attach" {
  role       = aws_iam_role.role.name
  policy_arn = aws_iam_policy.policy.arn
}

# Create an instance profile to attach the role to EC2
resource "aws_iam_instance_profile" "instance_profile" {
  name = "${var.KKE_ROLE_NAME}-instance-profile"
  role = aws_iam_role.role.name
}

variable "KKE_BUCKET_NAME" {
  type = string
}

variable "KKE_POLICY_NAME" {
  type = string
}

variable "KKE_ROLE_NAME" {
  type = string
}



data "aws_ami" "amazon_linux" {
  most_recent = true

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  owners = ["amazon"]
}
