resource "aws_vpc" "xfusion-vpc" {
  cidr_block = "10.0.0.0/16"
   tags = {
    Name = "xfusion-vpc"
  }
}

resource "aws_vpc" "datacenter-vpc" {
  cidr_block = "192.168.0.0/24"
   tags = {
    Name = "datacenter-vpc"
  }
}

## Create VPC with aws assigned IPv6
## Error: creating EC2 VPC: operation error EC2: CreateVpc, https response error StatusCode: 400, RequestID: e8a918cf-0ef9-487c-89f6-cd6a1c137f18, api error InvalidParameterValue: Value (None) for parameter cidrBlock is invalid. This is not a valid CIDR block.
## Resolution:  The error occurs because IPv6 alone is not enough to create a VPC. AWS requires both IPv4 and IPv6 CIDR blocks.
resource "aws_vpc" "datacenter-vpc-ipv6" {
   cidr_block                     = "10.0.0.0/16"
   assign_generated_ipv6_cidr_block = true
   tags = {
    Name = "datacenter-vpc"
  }
}