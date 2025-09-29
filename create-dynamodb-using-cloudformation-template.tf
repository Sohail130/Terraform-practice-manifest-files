resource "aws_cloudformation_stack" "nautilus-dynamodb-stack" {
  name = "datacenter-dynamodb-stack-t1q1"
  template_body = local.cf_template_body

  #   parameters = {
  #   DummyParam = var.KKE_DYNAMODB_TABLE_NAME
  # }
  lifecycle {
    ignore_changes = [ parameters ]
  }
}

variable "KKE_DYNAMODB_TABLE_NAME" {
  description = "DynamoDB table name"
  type        = string
  default = "datacenter-cf-dynamodb-table-t1q1"
}

locals {
  cf_template_body = <<JSON
{
  "AWSTemplateFormatVersion": "2010-09-09",
  "Resources": {
    "MyDynamoDBTable": {
      "Type": "AWS::DynamoDB::Table",
      "Properties": {
        "TableName": "nautilus-cf-dynamodb-table",
        "AttributeDefinitions": [
          {
            "AttributeName": "ID",
            "AttributeType": "S"
          }
        ],
        "KeySchema": [
          {
            "AttributeName": "ID",
            "KeyType": "HASH"
          }
        ],
        "ProvisionedThroughput": {
          "ReadCapacityUnits": 5,
          "WriteCapacityUnits": 5
        }
      }
    }
  }
}
JSON

}

# Output.tf

output "KKE_stack_name" {
  value = aws_cloudformation_stack.nautilus-dynamodb-stack.name
}