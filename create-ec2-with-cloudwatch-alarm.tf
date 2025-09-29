resource "aws_sns_topic" "sns_topic" {
  name = "devops-sns-topic"
}


resource "aws_instance" "devops-ec2" {
 ami = "ami-0c02fb55956c7d316"
 tags = {
    Name = "devops-ec2"
 } 

 instance_type = "t2.micro"

}

resource "aws_cloudwatch_metric_alarm" "devops-alarm" {
  alarm_name                = "devops-alarm"
  comparison_operator       = "GreaterThanOrEqualToThreshold"
  evaluation_periods        = 1
  metric_name               = "CPUUtilization"
  namespace                 = "AWS/EC2"
  period                    = 300
  statistic                 = "Average"
  threshold                 = 90
  alarm_description         = "This metric monitors ec2 cpu utilization"
  insufficient_data_actions = []

  dimensions = {
    InstanceId = aws_instance.devops-ec2.id
  }
  
  alarm_actions = [aws_sns_topic.sns_topic.arn]
}

output "KKE_instance_name" {
  value = aws_instance.devops-ec2.tags["Name"]
}

output "KKE_alarm_name" {
  value = aws_cloudwatch_metric_alarm.devops-alarm.alarm_name
}

