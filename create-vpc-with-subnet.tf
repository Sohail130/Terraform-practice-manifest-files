resource "aws_vpc" "devops_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = var.KKE_VPC_NAME
  }
}

resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.devops_vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = var.KKE_SUBNET_NAME
  }
  depends_on = [ aws_vpc.devops_vpc ]
}

variable "KKE_VPC_NAME" {
  type = string
}

variable "KKE_SUBNET_NAME" {
  type = string
}


output "vpc_subnet" {
  value       = aws_vpc.devops-vpc.tags["Name"]
  
}

output "subnet" {
  value       = aws_subnet.main.tags["Name"]
}