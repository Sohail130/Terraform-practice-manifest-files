resource "tls_private_key" "nautilus-key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}


resource "aws_key_pair" "nautilus-kp" {
  key_name   = "nautilus-kp"
  public_key = tls_private_key.nautilus-key.public_key_openssh
  
}

resource "local_file" "foo" {
    filename = "/home/bob/nautilus-kp.pem"
    content = tls_private_key.nautilus-key.private_key_pem
    file_permission      = "0600"
}  