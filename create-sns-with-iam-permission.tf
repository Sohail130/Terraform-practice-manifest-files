# main.tf
resource "aws_sns_topic" "datacenter-sns" {
  name = local.KKE_SNS_TOPIC_NAME

}

resource "aws_iam_role" "datacenter-sns-role" {
  name = local.KKE_ROLE_NAME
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

resource "aws_iam_policy" "datacenter-sns-policy" {
  name = local.KKE_POLICY_NAME
  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "VisualEditor0",
            "Effect": "Allow",
            "Action": [
                "sns:Publish",
            ],
            "Resource": aws_sns_topic.datacenter-sns.arn
        }
    ]
})
}

resource "aws_iam_role_policy_attachment" "datacenter-sns-role-policy-attachment" {
  role = aws_iam_role.datacenter-sns-role.name
  policy_arn = aws_iam_policy.datacenter-sns-policy.arn
}

#output.tf

output "kke_sns_topic_name" {
 value = aws_sns_topic.datacenter-sns.name 
}

output "kke_role_name" {
 value = aws_iam_role.datacenter-sns-role.name
}

output "kke_policy_name" {
 value = aws_iam_policy.datacenter-sns-policy.name 
}





# local.tf

locals {
  KKE_SNS_TOPIC_NAME = "devops-sns-topic"
  KKE_ROLE_NAME = "devops-sns-role"
  KKE_POLICY_NAME = "devops-sns-policy"
}