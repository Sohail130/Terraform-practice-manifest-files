resource "aws_secretsmanager_secret" "datacenter_secret" {
  name = "datacenter-db-password"

}

resource "aws_secretsmanager_secret_version" "secret_version" {
  secret_id     = aws_secretsmanager_secret.datacenter_secret.id
  secret_string = var.KKE_DB_PASSWORD
}

variable "KKE_DB_PASSWORD" {
  type = string
  sensitive = true
}

#terraform.tfvars

# KKE_DB_PASSWORD="SuperSecretPassword123!"

output "kke_secret_arn" {
  value = aws_secretsmanager_secret.datacenter_secret.arn
}

output "kke_secret_string" {
  value = var.KKE_DB_PASSWORD
  sensitive = true
}