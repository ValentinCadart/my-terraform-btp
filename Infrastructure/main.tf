module "btp" {
  source                      = "./modules/btp"
  globalaccount               = var.globalaccount
  subaccount_emergency_admins = var.subaccount_emergency_admins
  subaccount_administrators   = var.subaccount_administrators
  subaccount_developers       = var.subaccount_developers
}

module "cf" {
  source             = "./modules/cf"
  subaccount_url     = module.btp.subaccount_url
  cf_api_url         = module.btp.cf_api_url
  cf_org_id          = module.btp.cf_org_id
  cf_space_manager   = var.cf_space_manager
  cf_space_developer = var.cf_space_developer
  depends_on         = [module.btp]
}

module "hana" {
  source        = "./modules/hana"
  hana_id       = module.btp.hana_id
  hana_password = var.hana_password
  subaccount_id = module.btp.subaccount_id
  cf_org_id     = module.btp.cf_org_id
  cf_space_id   = module.cf.cf_space_id
  depends_on    = [module.cf]
}