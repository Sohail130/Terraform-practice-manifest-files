resource "aws_iam_user" "lb" {
  name = var.KKE_USER_NAME
  
  provisioner "local-exec" {
    command = "echo KKE iamuser_mark has been created successfully! > /home/bob/terraform/KKE_user_created.log"
  }

}

variable "KKE_USER_NAME" {
  type = string
}

# KKE_USER_NAME = "iamuser_mark"

output "kke_iam_user_name" {
  value = aws_iam_user.lb.name
}