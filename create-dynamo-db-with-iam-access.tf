resource "aws_dynamodb_table" "nautilus-dynamodb-table" {
  name           = var.KKE_TABLE_NAME
  billing_mode   = "PROVISIONED"
  read_capacity  = 20
  write_capacity = 20
  hash_key       = "UserId"
#  range_key      = "GameTitle"

  attribute {
    name = "UserId"
    type = "S"
  }

}

resource "aws_iam_policy" "nautilus_policy" {
  name = var.KKE_POLICY_NAME

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = jsonencode(
    {
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "dynamodb:GetItem",
                "dynamodb:Scan",
				"dynamodb:Query"
            ],
            Resource: aws_dynamodb_table.nautilus-dynamodb-table.arn
        },
        
    ]
}
  )
}



resource "aws_iam_role" "nautilus_role" {
  name = var.KKE_ROLE_NAME
 assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })

}

resource "aws_iam_role_policy_attachment" "test-attach" {
  role       = aws_iam_role.nautilus_role.name
  policy_arn = aws_iam_policy.nautilus_policy.arn
}



variable "KKE_TABLE_NAME" {
  type = string
}

variable "KKE_ROLE_NAME" {
  type = string
}

variable "KKE_POLICY_NAME" {
  type = string
}

# KKE_TABLE_NAME="nautilus-table"
# KKE_ROLE_NAME="nautilus-role"
# KKE_POLICY_NAME="nautilus-readonly-policy"

output "kke_dynamodb_table" {
  description = "Name of the DynamoDB table"
  value       = aws_dynamodb_table.nautilus-dynamodb-table.name
}

output "kke_iam_role_name" {
  description = "IAM Role name"
  value       = aws_iam_role.nautilus_role.name
}

output "kke_iam_policy_name" {
  description = "IAM Policy name"
  value       = aws_iam_policy.nautilus_policy.name
}
