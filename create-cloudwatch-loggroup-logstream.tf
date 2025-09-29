resource "aws_cloudwatch_log_group" "datacenter-log-group" {
  name = "datacenter-log-group"

#   tags = {
#     Environment = "production"
#     Application = "serviceA"
#   }
}

resource "aws_cloudwatch_log_stream" "foo" {
  name           = "datacenter-log-stream"
  log_group_name = aws_cloudwatch_log_group.datacenter-log-group.name
}