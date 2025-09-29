resource "aws_instance" "web" {
  ami           = "ami-0f09ed56128e994fe"
  instance_type = "t2.micro"

  tags = {
    Name = "datacenter-ec2"
  }

}

resource "aws_eip" "lb" {
  instance = aws_instance.web.id
  domain   = "vpc"

  tags = {
    Name = "datacenter-eip"
  }
}

resource "aws_eip_association" "eip_assoc" {
  instance_id   = aws_instance.web.id
  allocation_id = aws_eip.lb.id
}

output "KKE_instance_name" {
  value = aws_instance.web.tags["Name"]
}

output "KKE_eip" {
  value = aws_eip.lb.public_ip
}