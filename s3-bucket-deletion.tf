
# Add your code below

## Since task was to delete s3 bucket using aws cli, hence we used null_resource.

# Step 1: Copy objects from the bucket to /opt/s3-backup/
resource "null_resource" "copy_s3_backup" {
  provisioner "local-exec" {
    command = "aws s3 cp s3://nautilus-bck-20411 /opt/s3-backup/ --recursive"
  }
}

# Step 2: Empty the bucket
resource "null_resource" "empty_bucket" {
  provisioner "local-exec" {
    command = "aws s3 rm s3://nautilus-bck-20411 --recursive"
  }

  depends_on = [null_resource.copy_s3_backup]
}

# Step 3: Delete the bucket
resource "null_resource" "delete_bucket" {
  provisioner "local-exec" {
    command = "aws s3 rb s3://nautilus-bck-20411"
  }

  depends_on = [null_resource.empty_bucket]
}


# aws ec2 describe-instances --instance-ids i-55e10aa75ec896e87 --region us-east-1 \
#   --query "Reservations[].Instances[].State.Name"

# i-55e10aa75ec896e87