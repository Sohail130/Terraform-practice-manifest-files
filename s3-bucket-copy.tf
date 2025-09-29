resource "aws_s3_bucket" "my_bucket" {
  bucket = "datacenter-cp-30360"
  # acl    = "private"

  tags = {
    Name        = "datacenter-cp-30360"
  }


}

resource "aws_s3_object" "datacenter_file" {
  bucket = "datacenter-cp-30360"
  key    = "datacenter.txt"
  source = "/tmp/datacenter.txt"
  acl    = "private"
}


