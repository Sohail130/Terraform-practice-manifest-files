resource "aws_iam_user" "lb" {
  name = "iamuser_mark"

}

######## Creating iam user using var #####
resource "aws_iam_user" "lb1" {
  name = var.KKE_user
  
}

variable "KKE_user" {
  type = string
  default = "iamuser_jim"
}

