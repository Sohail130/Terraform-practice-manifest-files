resource "aws_sns_topic"  "datacenter-sns-topic" {
  name = "datacenter-sns-topic"
}

resource "aws_cloudwatch_metric_alarm" "datacenter-cpu-alarm" {
  alarm_name                = "datacenter-cpu-alarm"
  comparison_operator       = "GreaterThanOrEqualToThreshold"
  evaluation_periods        = 2
  metric_name               = "CPUUtilization"
  namespace                 = "AWS/EC2"
  period                    = 120
  statistic                 = "Average"
  threshold                 = 80
  alarm_description         = "This metric monitors ec2 cpu utilization"
  insufficient_data_actions = []
  actions_enabled = true
  alarm_actions = [aws_sns_topic.datacenter-sns-topic.arn]
}

output "KKE_sns_topic_name" {
  value = aws_sns_topic.datacenter-sns-topic.name
}

output "KKE_cloudwatch_alarm_name" {
  value = aws_cloudwatch_metric_alarm.datacenter-cpu-alarm.alarm_name
}