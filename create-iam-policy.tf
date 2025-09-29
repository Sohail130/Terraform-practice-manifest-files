resource "aws_iam_policy" "policy" {
  name        = "iampolicy_james"
#   path        = "/"
#   description = "My test policy"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action = [
          "ec2:DescribeInstances",
          "ec2:DescribeImages",
          "ec2:DescribeSnapshots"
        ]
        
        Resource = "*"
      }
    ]
  })
}