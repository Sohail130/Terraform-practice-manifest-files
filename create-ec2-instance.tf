resource "aws_instance" "devops-ec2" {
    ami = "ami-0c101f26f147fa7fd"
    instance_type = "t2.micro"
    key_name = aws_key_pair.devops-kp.key_name

   tags = {
    Name = "devops-ec2"
  }
}

resource "aws_key_pair" "devops-kp" {
 key_name = "devops-kp"
 public_key = file("/home/bob/.ssh/id_rsa.pub") 
}