resource "aws_opensearch_domain" "example" {
  domain_name    = "datacenter-es"
#   engine_version = "Elasticsearch_7.10"

#   cluster_config {
#     instance_type = "r4.large.search"
#   }

#   tags = {
#     Domain = "TestDomain"
#   }
}