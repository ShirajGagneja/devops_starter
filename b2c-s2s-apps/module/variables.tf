variable "tenant_host" {
  type = string
}

variable "domains" {
  type = list(string)
}

variable "app_prefix" {
  type    = string
  default = "svc"
}