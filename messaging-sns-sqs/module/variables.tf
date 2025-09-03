variable "topic_name" {
  type = string
}

variable "domains" {
  type = list(string)
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "account_id" {
  type = string
}