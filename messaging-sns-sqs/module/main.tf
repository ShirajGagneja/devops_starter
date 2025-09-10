terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = ">= 5.0" }
  }
}

# We won't apply; provider remains inert.
provider "aws" { region = var.region }

# TODO: Implement locals for topic_arn and queues
locals {
  # Add your topic ARN composition here
  # Add your queues structure here
}

# TODO: Implement queue access policies
# data "aws_iam_policy_document" "queue_policies" {
#   # Add your policy implementation here
# }

# TODO: Implement subscription mappings
# locals {
#   # Add your subscriptions mapping here
# }

resource "aws_sns_topic" "demo" {

  name = var.topic_name
  region = var.region

}

output "sns_topic_name" {
    topic = aws_sns_topic.demo.arn
}

resource "aws_iam_policy" "policy" {


  json = "
  principal
  effect

  stringlikearn : 
  "aws_sns_topic.demo.arn"
  "

}

resource "aws_sqs_queue" "dummy-sqs" {

  for_each = var.domains
  queue_name = each.value
  subscription-arn = sns-topic-arn
  dlq = true
  dlq-name = {each.value}-dlq

}