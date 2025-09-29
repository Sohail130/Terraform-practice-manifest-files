resource "aws_ebs_volume" "k8s_volume" {
  availability_zone = "us-east-1a"
  size              = 5
  type              = "gp2"

  tags = {
    Name        = "devops-vol"
  }
}

resource "aws_ebs_snapshot" "example_snapshot" {
  volume_id = aws_ebs_volume.k8s_volume.id

  tags = {
    Name = "devops-vol-ss"
  }
  description = "Devops Snapshot"
}

## Data is used after resource creation
data "aws_ebs_snapshot" "ebs_volumes" {


 filter {
   name   = "volume-size"
   values = ["5"]
 }

  filter {
    name   = "tag:Name"
    values = ["devops-vol-ss"]
  }

#   filter {
#     name = "snapshot-id"
#     values = [aws_ebs_snapshot.example_snapshot.id]
#   }
}

output "state" {
    value = data.aws_ebs_snapshot.ebs_volumes.state
  
}