resource "aws_sns_topic" "user_updates" {
  name = "nautilus-sns-topic"
}

resource "aws_sqs_queue" "user_updates_queue" {
  name  = "nautilus-sqs-queue"

}

resource "aws_sns_topic_subscription" "user_updates_sqs_target" {
  topic_arn = aws_sns_topic.user_updates.arn
  protocol  = "sqs"
  endpoint  = aws_sqs_queue.user_updates_queue.arn
}

output "kke_sns_topic_arn" {
  value = aws_sns_topic.user_updates.arn
}

output "kke_sqs_queue_url" {
 value =  aws_sqs_queue.user_updates_queue.url
}