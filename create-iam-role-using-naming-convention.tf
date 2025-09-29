# main.tf

resource "aws_iam_user" "user_creation" {
    name = "${local.name_prefix}-user"

  tags = local.common_tags
}

resource "aws_iam_role" "role_creation" {
  name = "${local.name_prefix}-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  }

  )
  tags = merge(local.common_tags, { RoleType = "EC2" })
}

# Locals.tf
locals {
  # Extract all valid alphanumeric segments and join them with "-"
  sanitized_project = lower(join("-", regexall("[a-zA-Z0-9]+", var.KKE_PROJECT)))
  sanitized_team    = lower(join("-", regexall("[a-zA-Z0-9]+", var.KKE_TEAM)))

  # Name prefix
  name_prefix = "${local.sanitized_project}-${local.sanitized_team}"

  # Common tags
  common_tags = {
    Project   = "nautilus"
    Team      = "dev-team"
    ManagedBy = "Terraform"
    Env       = var.KKE_ENVIRONMENT
  }
}


# Variable.tf

variable "KKE_PROJECT" {
  type = string
}

variable "KKE_TEAM" {
  type = string
}


variable "KKE_ENVIRONMENT" {
  type = string
}

# terraform.tfvars
# KKE_PROJECT     = "datacenter"
# KKE_TEAM        = "dev-team"
# KKE_ENVIRONMENT = "dev"



# outputs.tf

output "kke_user_name" {
  value = aws_iam_user.user_creation.name
}

output "kke_role_name" {
  value = aws_iam_role.role_creation.name
}

output "kke_tags_applied" {
  value = aws_iam_user.user_creation.tags
}