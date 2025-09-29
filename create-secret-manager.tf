resource "aws_secretsmanager_secret" "xfusion-secret" {
  name = "xfusion-secret"

}




variable "secret-creds" {
  default = {
    username = "admin"
    password = "Namin123"
  }

  type = map(string)
}

resource "aws_secretsmanager_secret_version" "example" {
  secret_id     = aws_secretsmanager_secret.xfusion-secret.id
  secret_string = jsonencode(var.secret-creds)
}