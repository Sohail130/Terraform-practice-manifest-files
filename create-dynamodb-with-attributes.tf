resource "aws_dynamodb_table" "tasks_table" {
  name           = var.KKE_TABLE_NAME
  billing_mode   = "PAY_PER_REQUEST"
  # read_capacity  = 20
  # write_capacity = 20
  hash_key       = "taskId"
  
  attribute {
    name = "taskId"
    type = "S"
  }
}

resource "aws_dynamodb_table_item" "task1" {
  table_name = aws_dynamodb_table.tasks_table.name
  hash_key   = aws_dynamodb_table.tasks_table.hash_key
  item = <<ITEM
  {
  "taskId": {"S": "1"},
  "description": {"S": "Learn DynamoDB"},
  "status": {"S": "completed"}
}
  ITEM
}

resource "aws_dynamodb_table_item" "task2" {
  table_name = aws_dynamodb_table.tasks_table.name
  hash_key   = aws_dynamodb_table.tasks_table.hash_key
  item = <<ITEM
{
  "taskId": {"S": "2"},
  "description": {"S": "Build To-Do App"},
  "status": {"S": "in-progress"}
}
  ITEM
}




variable "KKE_TABLE_NAME" {
  type = string
}

#KKE_TABLE_NAME="datacenter-tasks"

output "kke_dynamodb_table_name" {
  value = aws_dynamodb_table.datacenter-tasks.name
}

# Verification of table column data through aws cli:

# aws dynamodb get-item \
#   --table-name datacenter-tasks \
#   --key '{"taskId": {"S": "1"}}'

# aws dynamodb get-item \
#   --table-name datacenter-tasks \
#   --key '{"taskId": {"S": "2"}}'