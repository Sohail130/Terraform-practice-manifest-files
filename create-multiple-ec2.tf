resource "aws_instance" "web" {
  ami           = local.AMI_ID
  instance_type = var.KKE_INSTANCE_TYPE

  tags = {
    Name = "${var.KKE_INSTANCE_PREFIX}-${count.index + 1}"
  }

count = length(var.KKE_INSTANCE_COUNT)
key_name = var.KKE_KEY_NAME
}


variable "KKE_INSTANCE_COUNT" {
  type = number
}

variable "KKE_INSTANCE_TYPE" {
  type = string
}

variable "KKE_KEY_NAME" {
  type = string
}

variable "KKE_INSTANCE_PREFIX" {
  type = string
}


locals {
  AMI_ID = "ami-0f09ed56128e994fe"
}

output "kke_instance_names" {
  value       = [for i in aws_instance.web : i.tags["Name"]]
}