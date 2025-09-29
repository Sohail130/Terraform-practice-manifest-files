output "vpc_subnet" {
  value       = aws_vpc.devops-vpc.tags["Name"]
  
}

output "subnet" {
  value       = aws_subnet.main.tags["Name"]
}


output "KKE_instance_name" {
  value = aws_instance.web.tags["Name"]
}

output "KKE_eip" {
  value = aws_eip.lb.public_ip
}

output "kke_instance_names" {
  value       = [for i in aws_instance.web : i.tags["Name"]]
}

output "new_kke_bucket_name" {
  value = aws_s3_bucket.datacenter_sync.id
}

output "new_kke_bucket_acl" {
  value = aws_s3_bucket_acl.datacenter_sync_acl.acl
}

output "kke_dynamodb_table_name" {
  value = aws_dynamodb_table.datacenter-tasks.name
}