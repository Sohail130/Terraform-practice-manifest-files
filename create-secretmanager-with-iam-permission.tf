# main.tf

resource "aws_secretsmanager_secret" "nautilus-app-secret" {
  name = var.KKE_SECRET_NAME
}

resource "aws_secretsmanager_secret_version" "nautilus-app-secret-stored" {
  secret_id     = aws_secretsmanager_secret.nautilus-app-secret.id
  secret_string = jsonencode(var.KKE_SECRET_VALUE)
}


resource "aws_iam_role" "nautilus-app-role" {
  name = var.KKE_ROLE_NAME
  assume_role_policy = jsonencode({
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "sts:AssumeRole",
      "Principal": {
        "Service": "ec2.amazonaws.com"
      }
    }
  ]
})

}

# resource "aws_iam_policy" "nautilus-app-policy" {
#   name = var.KKE_POLICY_NAME
#   policy = jsonencode({
#   "Version": "2012-10-17",
#   "Statement": [
#     {
#       "Sid": "VisualEditor0",
#       "Effect": "Allow",
#       "Action": [
#         "secretsmanager:GetSecretValue",
#         "secretsmanager:DescribeSecret"
#       ],
#       "Resource": aws_secretsmanager_secret.nautilus-app-secret.arn
#     }
#   ]
# })

# }

# resource "aws_iam_role_policy_attachment" "nautilus-app-policy-attachment" {
#   role = aws_iam_role.nautilus-app-role.name
#   policy_arn = aws_iam_policy.nautilus-app-policy.arn

# }

resource "aws_iam_role_policy" "nautilus_app_policy" {
  name = var.KKE_POLICY_NAME
  role = aws_iam_role.nautilus-app-role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ]
        Resource = aws_secretsmanager_secret.nautilus-app-secret.arn
      }
    ]
  })
}












# variable.tf

variable "KKE_ROLE_NAME" {
 type = string
 default = "datacenter-app-role" 
}

variable "KKE_POLICY_NAME" {
  type = string
  default = "datacenter-app-policy"
}

variable "KKE_SECRET_NAME" {
  type = string
  default = "datacenter-app-secret"
}

variable "KKE_SECRET_VALUE" {
  type = map(string)
  default = {
  "db_user":"admin",
  "db_pass":"supersecret"
  }
}

# outputs.tf

output "KKE_secret_name" {
 value = aws_secretsmanager_secret.nautilus-app-secret.name 
}

output "KKE_role_name" {
  value = aws_iam_role.nautilus-app-role.name
}

output "KKE_policy_name" {
  value = aws_iam_role_policy.nautilus_app_policy.name
}