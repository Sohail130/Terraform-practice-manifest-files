resource "aws_vpc" "main" {
  cidr_block = var.KKE_VPC_CIDR
  tags = {
    Name = "datacenter-priv-vpc"
  }
}

resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.KKE_SUBNET_CIDR
  map_public_ip_on_launch = false ## Default is false only
  tags = {
    Name = "datacenter-priv-subnet"
  }
  
}




resource "aws_security_group" "allow_tls" {
  name        = "datacenter-priv-sg"
  description = "Allow internal VPC traffic only"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "allow_tls"
  }

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.KKE_VPC_CIDR]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags_all = {
    Name = "datacenter-priv-sg"
  }
}



resource "aws_instance" "web" {
  ami           = "ami-0f09ed56128e994fe"
  instance_type = var.ec2_instance

  tags = {
    Name = "datacenter-priv-ec2"
  }
  subnet_id = aws_subnet.main.id
  vpc_security_group_ids = [aws_security_group.allow_tls.id]
}



variable "KKE_VPC_CIDR" {
  type = string
  default = "10.0.0.0/16"
}

variable "KKE_SUBNET_CIDR" {
  type = string
  default = "10.0.1.0/24"
}

variable "ec2_instance" {
  type = string
  default = "t2.micro"
}

output "KKE_vpc_name" {
  value = aws_vpc.main.tags["Name"]
}

output "KKE_subnet_name" {
  value = aws_subnet.main.tags["Name"]
}

output "KKE_ec2_private" {
  value = aws_instance.web.tags["Name"]
}