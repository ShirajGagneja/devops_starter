module "messaging" {
  source = "../../module"

  topic_name = "events"
  account_id = "123456789012"  
  domains    = ["billing", "catalog", "search"]
  region     = "us-east-1"
}