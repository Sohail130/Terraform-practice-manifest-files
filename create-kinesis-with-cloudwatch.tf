resource "aws_kinesis_stream" "test_stream" {
  name             = "nautilus-kinesis-stream"
  shard_count      = 1
   retention_period = 48

  shard_level_metrics = [
    "IncomingBytes",
    "OutgoingBytes",
    "WriteProvisionedThroughputExceeded"
  ]

  stream_mode_details {
    stream_mode = "PROVISIONED"
  }


}



resource "aws_cloudwatch_metric_alarm" "foobar" {
  alarm_name                = "nautilus-kinesis-alarm"
  comparison_operator       = "GreaterThanThreshold"
  evaluation_periods        = 1
  metric_name               = "WriteProvisionedThroughputExceeded"
  namespace                 = "AWS/Kinesis"
  period                    = 60
  statistic                 = "Sum"
  threshold                 = 1
  alarm_description         = "Alert when WriteProvisionedThroughputExceeded metric exceeds 1."
  insufficient_data_actions = []

  dimensions = {
    StreamName = aws_kinesis_stream.test_stream.name
  }
}

output "kke_kinesis_stream_name" {
  value = aws_kinesis_stream.test_stream.name
}

output "kke_kinesis_alarm_name" {
  value = aws_cloudwatch_metric_alarm.foobar.alarm_name
}