resource "aws_dynamodb_table" "nautilus_app_table" {
  name = var.KKE_DYNAMODB_TABLE_NAME
  read_capacity = 1
  write_capacity = 1
  hash_key = "TestTableHashKey"
   attribute {
    name = "TestTableHashKey"
    type = "S"
  }

  tags = {
    Environment = var.KKE_ENVIRONMENT
  }
}

resource "aws_sns_topic" "nautilus_app_topic" {
  name = var.KKE_SNS_TOPIC_NAME
  tags = {
    Environment = var.KKE_ENVIRONMENT
  }
}

resource "aws_ssm_parameter" "ssm_param" {
  name        = var.KKE_SSM_PARAM_NAME
  description = "The parameter description"
  type        = "SecureString"
  value       = var.KKE_SSM_PARAM_VALUE

  tags = {
    Environment = var.KKE_ENVIRONMENT
  }
}



variable "KKE_ENVIRONMENT" {
  type = string
}

variable "KKE_DYNAMODB_TABLE_NAME" {
  type = string
}

variable "KKE_SNS_TOPIC_NAME" {
  type = string
}

variable "KKE_SSM_PARAM_NAME" {
  type = string
}

variable "KKE_SSM_PARAM_VALUE" {
  description = "Sensitive configuration value for SSM Parameter"
  type        = string
  sensitive   = true
}

#terraform.tfvars

# KKE_ENVIRONMENT = "dev"
# KKE_DYNAMODB_TABLE_NAME = "nautilus-app-table"
# KKE_SNS_TOPIC_NAME = "nautilus-app-topic"
# KKE_SSM_PARAM_NAME = "/nautilus/app/config"
# KKE_SSM_PARAM_VALUE = "superSecretConfigValue"


output "kke_dynamodb_table_name" {
  value = aws_dynamodb_table.nautilus_app_table.name
}

output "kke_sns_topic_arn" {
  value = aws_sns_topic.nautilus_app_topic.arn
}

output "kke_ssm_parameter_name" {
  value = aws_ssm_parameter.ssm_param.name
}
