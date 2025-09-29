resource "aws_sns_topic" "sns_topic" {
  name = "datacenter-sns-topic-t1q3"
}

resource "aws_instance" "datacenter-ec2-t1q3" {
  ami = " ami-0c02fb55956c7d316"
  instance_type = "t2.micro"
  tags = {
    Name = "datacenter-ec2-t1q3"
  }

}

resource "aws_cloudwatch_metric_alarm" "datacenter-alarm-t1q3" {
  alarm_name                = "datacenter-alarm-t1q3"
  comparison_operator       = "GreaterThanOrEqualToThreshold"
  evaluation_periods        = 1
  metric_name               = "CPUUtilization"
  namespace                 = "AWS/EC2"
  period                    = 300
  statistic                 = "Average"
  threshold                 = 90
  alarm_description         = "This metric monitors ec2 cpu utilization"
  insufficient_data_actions = []
  actions_enabled = true
  dimensions = {
    InstanceId = aws_instance.datacenter-ec2-t1q3.id
  }
  alarm_actions = [aws_sns_topic.sns-topic.arn]
}

output "KKE_instance_name" {
  value = aws_instance.datacenter-ec2-t1q3.tags["Name"]
}

output "KKE_alarm_name" {
  value = aws_cloudwatch_metric_alarm.datacenter-alarm-t1q3.alarm_name
}