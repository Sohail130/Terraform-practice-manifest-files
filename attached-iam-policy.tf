# Create IAM user
resource "aws_iam_user" "user" {
  name = "iamuser_mark"

  tags = {
    Name = "iamuser_mark"
  }
}

# Create IAM Policy
resource "aws_iam_policy" "policy" {
  name        = "iampolicy_mark"
  description = "IAM policy allowing EC2 read actions for mark"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["ec2:Read*"]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_policy_attachment" "policy_attachment" {
    name = "ec2-read-access-policy"
    users = [aws_iam_user.user.name]
    policy_arn = aws_iam_policy.policy.arn
  
}