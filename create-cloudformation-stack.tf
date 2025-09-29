resource "aws_cloudformation_stack" "nautilus_stack" {
  name          = "nautilus-stack"
  template_body = <<STACK
{
  "AWSTemplateFormatVersion": "2010-09-09",
  "Description": "CloudFormation stack to create an S3 bucket with versioning enabled",
  "Resources": {
    "NautilusBucket": {
      "Type": "AWS::S3::Bucket",
      "Properties": {
        "BucketName": "nautilus-bucket-9998",
        "VersioningConfiguration": {
          "Status": "Enabled"
        }
      }
    }
  }
}
STACK
}
