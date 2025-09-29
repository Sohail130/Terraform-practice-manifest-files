variable "devops_var" {
  type = string
  default = "devops-vpc"
}

variable "KKE_sg" {
  type = string
  default = "datacenter-sg"
}

variable "KKE_eip" {
  type = string
  default = "devops-eip"
}

variable "KKE_user" {
  type = string
  default = "iamuser_jim"
}

variable "KKE_iampolicy" {
  type = string
  default = "iampolicy_rose"
}

variable "KKE_VPC_NAME" {
  type = string
}

variable "KKE_SUBNET_NAME" {
  type = string
}

variable "KKE_INSTANCE_COUNT" {
  type = number
}

variable "KKE_INSTANCE_TYPE" {
  type = string
}

variable "KKE_KEY_NAME" {
  type = string
}

variable "KKE_INSTANCE_PREFIX" {
  type = string
}

variable "KKE_BUCKET" {
type = string
default = "datacenter-sync-17240"
}


locals {
  AMI_ID = "ami-0f09ed56128e994fe"
}

variable "KKE_BUCKET_NAME" {
  type = string
}

variable "KKE_BUCKET_NAME" {
  type = string
}

variable "KKE_POLICY_NAME" {
  type = string
}

variable "KKE_ROLE_NAME" {
  type = string
}

# Variables 

variable "KKE_ROLE_NAME" {
  type = string
}

variable "KKE_POLICY_NAME" {
  type = string
}

variable "KKE_ROLE_NAME" {
 type = string
 default = "nautilus-app-role" 
}

variable "KKE_POLICY_NAME" {
  type = string
  default = "nautilus-app-policy"
}

variable "KKE_SECRET_NAME" {
  type = string
  default = "nautilus-app-secret"
}

variable "KKE_TABLE_NAME" {
  type = string
}