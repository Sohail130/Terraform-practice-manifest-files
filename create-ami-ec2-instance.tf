# Provision EC2 instance
resource "aws_instance" "ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"
  vpc_security_group_ids = [
    "sg-2993c601c1791ff80"
  ]

  tags = {
    Name = "xfusion-ec2"
  }
}



resource "aws_ami_from_instance" "xfusion-ec2-ami" {
  name = "xfusion-ec2-ami"
  source_instance_id = aws_instance.ec2.id

}

### Check AMI is available after creation, By default instance will require reboot
data "aws_ami" "xfusion_ami_status" {
  most_recent = true
  filter {
    name   = "image-id"
    values = [aws_ami_from_instance.xfusion-ec2-ami.id]
  }
}

output "ami_state" {
  value = data.aws_ami.xfusion_ami_status.state
}