# main.tf
resource "aws_iam_role" "xfusion-role" {
  name                = var.KKE_ROLE_NAME
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
  
}

resource "aws_iam_policy" "policy" {
  name = var.KKE_POLICY_NAME
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = ["ec2:Describe*"]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "xfusion-attach" {
  role       = aws_iam_role.xfusion-role.name
  policy_arn = aws_iam_policy.policy.arn
}

# Variables 

variable "KKE_ROLE_NAME" {
  type = string
}

variable "KKE_POLICY_NAME" {
  type = string
}



# outputs.tf

output "kke_iam_role_name" {
  value = aws_iam_role.xfusion-role.name
}

output "kke_iam_policy_name" {
  value = aws_iam_policy.policy.name
}