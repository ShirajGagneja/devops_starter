module "b2c_apps" {
  source = "../../module"

  tenant_host = "contoso-b2c.b2clogin.com"
  domains     = ["billing", "catalog"]
  app_prefix  = "svc"
}