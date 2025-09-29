# variables.tf

variable "KKE_ENV_TAGS" {
  description = "Environment-specific metadata for S3 buckets"
  type = map(object({
    bucket_name = string
    owner       = string
    backup      = bool
  }))
  default = {
    Dev = {
      bucket_name = "nautilus-dev-bucket-29025"
      owner       = "Alice"
      backup      = false
    }
    Staging = {
      bucket_name = "nautilus-staging-bucket-29025"
      owner       = "Bob"
      backup      = true
    }
    Prod = {
      bucket_name = "nautilus-prod-bucket-29025"
      owner       = "Carol"
      backup      = true
    }
  }
}
# main.tf

# Create S3 buckets per environment
resource "aws_s3_bucket" "kke_buckets" {
  for_each = var.KKE_ENV_TAGS

  bucket = each.value.bucket_name
  acl    = "private"

  # Add tags
  tags = {
    Name        = each.value.bucket_name
    Environment = each.key
    Owner       = each.value.owner
    Backup      = each.value.backup ? "true" : "false"
  }

  lifecycle {
    ignore_changes = [tags]
  }
}

# Add lifecycle rules for Staging and Prod buckets
resource "aws_s3_bucket_lifecycle_configuration" "kke_lifecycle" {
  for_each = { for k, v in var.KKE_ENV_TAGS : k => v if v.backup }

  bucket = aws_s3_bucket.kke_buckets[each.key].id

  rule {
    id     = "MoveToGlacier"
    status = "Enabled"

    transition {
      days          = 30
      storage_class = "GLACIER"
    }
  }
}

# Bucket policy to allow public read
resource "aws_s3_bucket_policy" "kke_policy" {
  for_each = var.KKE_ENV_TAGS

  bucket = aws_s3_bucket.kke_buckets[each.key].id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = ["s3:GetObject"]
        Resource  = "${aws_s3_bucket.kke_buckets[each.key].arn}/*"
      }
    ]
  })

  depends_on = [aws_s3_bucket.kke_buckets]
}

#outputs.tf

output "kke_bucket_names" {
  description = "Names of the created S3 buckets"
  value       = [for b in aws_s3_bucket.kke_buckets : b.bucket]
}

#=====================================

# terraform show
# # aws_s3_bucket.bucket_creation_using_for_loop["Dev"]:
# resource "aws_s3_bucket" "bucket_creation_using_for_loop" {
#     acceleration_status         = null
#     arn                         = "arn:aws:s3:::nautilus-dev-bucket-31091"
#     bucket                      = "nautilus-dev-bucket-31091"
#     bucket_domain_name          = "nautilus-dev-bucket-31091.s3.amazonaws.com"
#     bucket_prefix               = null
#     bucket_regional_domain_name = "nautilus-dev-bucket-31091.s3.us-east-1.amazonaws.com"
#     force_destroy               = false
#     hosted_zone_id              = "Z3AQBSTGFYJSTF"
#     id                          = "nautilus-dev-bucket-31091"
#     object_lock_enabled         = false
#     policy                      = null
#     region                      = "us-east-1"
#     request_payer               = "BucketOwner"
#     tags                        = {
#         "Environment" = "Dev"
#         "Name"        = "nautilus-dev-bucket-31091"
#         "Owner"       = "Alice"
#     }
#     tags_all                    = {
#         "Environment" = "Dev"
#         "Name"        = "nautilus-dev-bucket-31091"
#         "Owner"       = "Alice"
#     }

#     grant {
#         id          = "75aa57f09aa0c8caeab4f8c24e99d10f8e7faeebf76c078efc7c6caea54ba06a"
#         permissions = [
#             "FULL_CONTROL",
#         ]
#         type        = "CanonicalUser"
#         uri         = null
#     }

#     server_side_encryption_configuration {
#         rule {
#             bucket_key_enabled = false

#             apply_server_side_encryption_by_default {
#                 kms_master_key_id = null
#                 sse_algorithm     = "AES256"
#             }
#         }
#     }

#     versioning {
#         enabled    = false
#         mfa_delete = false
#     }
# }

# # aws_s3_bucket.bucket_creation_using_for_loop["Prod"]:
# resource "aws_s3_bucket" "bucket_creation_using_for_loop" {
#     acceleration_status         = null
#     arn                         = "arn:aws:s3:::nautilus-prod-bucket-31091"
#     bucket                      = "nautilus-prod-bucket-31091"
#     bucket_domain_name          = "nautilus-prod-bucket-31091.s3.amazonaws.com"
#     bucket_prefix               = null
#     bucket_regional_domain_name = "nautilus-prod-bucket-31091.s3.us-east-1.amazonaws.com"
#     force_destroy               = false
#     hosted_zone_id              = "Z3AQBSTGFYJSTF"
#     id                          = "nautilus-prod-bucket-31091"
#     object_lock_enabled         = false
#     policy                      = null
#     region                      = "us-east-1"
#     request_payer               = "BucketOwner"
#     tags                        = {
#         "Environment" = "Prod"
#         "Name"        = "nautilus-prod-bucket-31091"
#         "Owner"       = "Carol"
#     }
#     tags_all                    = {
#         "Environment" = "Prod"
#         "Name"        = "nautilus-prod-bucket-31091"
#         "Owner"       = "Carol"
#     }

#     grant {
#         id          = "75aa57f09aa0c8caeab4f8c24e99d10f8e7faeebf76c078efc7c6caea54ba06a"
#         permissions = [
#             "FULL_CONTROL",
#         ]
#         type        = "CanonicalUser"
#         uri         = null
#     }

#     server_side_encryption_configuration {
#         rule {
#             bucket_key_enabled = false

#             apply_server_side_encryption_by_default {
#                 kms_master_key_id = null
#                 sse_algorithm     = "AES256"
#             }
#         }
#     }

#     versioning {
#         enabled    = false
#         mfa_delete = false
#     }
# }

# # aws_s3_bucket.bucket_creation_using_for_loop["Staging"]:
# resource "aws_s3_bucket" "bucket_creation_using_for_loop" {
#     acceleration_status         = null
#     arn                         = "arn:aws:s3:::nautilus-staging-bucket-31091"
#     bucket                      = "nautilus-staging-bucket-31091"
#     bucket_domain_name          = "nautilus-staging-bucket-31091.s3.amazonaws.com"
#     bucket_prefix               = null
#     bucket_regional_domain_name = "nautilus-staging-bucket-31091.s3.us-east-1.amazonaws.com"
#     force_destroy               = false
#     hosted_zone_id              = "Z3AQBSTGFYJSTF"
#     id                          = "nautilus-staging-bucket-31091"
#     object_lock_enabled         = false
#     policy                      = null
#     region                      = "us-east-1"
#     request_payer               = "BucketOwner"
#     tags                        = {
#         "Environment" = "Staging"
#         "Name"        = "nautilus-staging-bucket-31091"
#         "Owner"       = "Bob"
#     }
#     tags_all                    = {
#         "Environment" = "Staging"
#         "Name"        = "nautilus-staging-bucket-31091"
#         "Owner"       = "Bob"
#     }

#     grant {
#         id          = "75aa57f09aa0c8caeab4f8c24e99d10f8e7faeebf76c078efc7c6caea54ba06a"
#         permissions = [
#             "FULL_CONTROL",
#         ]
#         type        = "CanonicalUser"
#         uri         = null
#     }

#     server_side_encryption_configuration {
#         rule {
#             bucket_key_enabled = false

#             apply_server_side_encryption_by_default {
#                 kms_master_key_id = null
#                 sse_algorithm     = "AES256"
#             }
#         }
#     }

#     versioning {
#         enabled    = false
#         mfa_delete = false
#     }
# }

# # aws_s3_bucket_lifecycle_configuration.kke_lifecycle["Prod"]:
# resource "aws_s3_bucket_lifecycle_configuration" "kke_lifecycle" {
#     bucket                                 = "nautilus-prod-bucket-31091"
#     expected_bucket_owner                  = null
#     id                                     = "nautilus-prod-bucket-31091"
#     transition_default_minimum_object_size = "all_storage_classes_128K"

#     rule {
#         id     = "MoveToGlacier"
#         prefix = null
#         status = "Enabled"

#         filter {
#             prefix = null
#         }

#         transition {
#             days          = 30
#             storage_class = "GLACIER"
#         }
#     }
# }

# # aws_s3_bucket_lifecycle_configuration.kke_lifecycle["Staging"]:
# resource "aws_s3_bucket_lifecycle_configuration" "kke_lifecycle" {
#     bucket                                 = "nautilus-staging-bucket-31091"
#     expected_bucket_owner                  = null
#     id                                     = "nautilus-staging-bucket-31091"
#     transition_default_minimum_object_size = "all_storage_classes_128K"

#     rule {
#         id     = "MoveToGlacier"
#         prefix = null
#         status = "Enabled"

#         filter {
#             prefix = null
#         }

#         transition {
#             days          = 30
#             storage_class = "GLACIER"
#         }
#     }
# }

# # aws_s3_bucket_policy.kke_bucket_policy["Dev"]:
# resource "aws_s3_bucket_policy" "kke_bucket_policy" {
#     bucket = "nautilus-dev-bucket-31091"
#     id     = "nautilus-dev-bucket-31091"
#     policy = jsonencode(
#         {
#             Statement = [
#                 {
#                     Action    = [
#                         "s3:Get*",
#                         "s3:List*",
#                         "s3:Describe*",
#                     ]
#                     Effect    = "Allow"
#                     Principal = "*"
#                     Resource  = [
#                         "arn:aws:s3:::nautilus-dev-bucket-31091",
#                         "arn:aws:s3:::nautilus-dev-bucket-31091/*",
#                     ]
#                     Sid       = "PublicReadAccess"
#                 },
#             ]
#             Version   = "2012-10-17"
#         }
#     )
# }

# # aws_s3_bucket_policy.kke_bucket_policy["Prod"]:
# resource "aws_s3_bucket_policy" "kke_bucket_policy" {
#     bucket = "nautilus-prod-bucket-31091"
#     id     = "nautilus-prod-bucket-31091"
#     policy = jsonencode(
#         {
#             Statement = [
#                 {
#                     Action    = [
#                         "s3:Get*",
#                         "s3:List*",
#                         "s3:Describe*",
#                     ]
#                     Effect    = "Allow"
#                     Principal = "*"
#                     Resource  = [
#                         "arn:aws:s3:::nautilus-prod-bucket-31091",
#                         "arn:aws:s3:::nautilus-prod-bucket-31091/*",
#                     ]
#                     Sid       = "PublicReadAccess"
#                 },
#             ]
#             Version   = "2012-10-17"
#         }
#     )
# }

# # aws_s3_bucket_policy.kke_bucket_policy["Staging"]:
# resource "aws_s3_bucket_policy" "kke_bucket_policy" {
#     bucket = "nautilus-staging-bucket-31091"
#     id     = "nautilus-staging-bucket-31091"
#     policy = jsonencode(
#         {
#             Statement = [
#                 {
#                     Action    = [
#                         "s3:Get*",
#                         "s3:List*",
#                         "s3:Describe*",
#                     ]
#                     Effect    = "Allow"
#                     Principal = "*"
#                     Resource  = [
#                         "arn:aws:s3:::nautilus-staging-bucket-31091",
#                         "arn:aws:s3:::nautilus-staging-bucket-31091/*",
#                     ]
#                     Sid       = "PublicReadAccess"
#                 },
#             ]
#             Version   = "2012-10-17"
#         }
#     )
# }


# Outputs:

# kke_bucket_names = [
#     "nautilus-dev-bucket-31091",
#     "nautilus-prod-bucket-31091",
#     "nautilus-staging-bucket-31091",
# ]
