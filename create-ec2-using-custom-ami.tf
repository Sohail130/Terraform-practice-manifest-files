resource "aws_ami_from_instance" "example" {
  name               = "nautilus-ec2-ami"
  source_instance_id = "i-53efbd816a45f456f"
}

resource "aws_instance" "web" {
  ami           = aws_ami_from_instance.example.id
  instance_type = "t2.micro"

  tags = {
    Name = "nautilus-ec2-new"
  }
}
output "KKE_ami_id" {
  value = aws_ami_from_instance.example.id
}

output "KKE_new_instance_id" {
  value = aws_instance.web.id
}