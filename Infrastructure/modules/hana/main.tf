data "btp_subaccount_service_instances" "all" {
  subaccount_id = var.subaccount_id
}

locals {
  db_exists = length( [for i in data.btp_subaccount_service_instances.all.values : i if i.name == "hana-db"] ) > 0
  base_params = {
    memory         = 16
    storage        = 80
    vcpu           = 1
    systempassword = var.hana_password
    whitelistIPs   = ["0.0.0.0/0"]
  }
}

resource "btp_subaccount_service_instance" "hana_cloud_trial_hana" {
  subaccount_id   = var.subaccount_id
  serviceplan_id  = var.hana_id
  name            = "hana-db"
  parameters      = jsonencode({
                    data = merge(
                      local.base_params,
                      local.db_exists ? {} : {
                        databaseMappings = [
                          {
                            organization_guid = var.cf_org_id
                            space_guid        = var.cf_space_id
                          }
                        ]
                      })
                  })
  timeouts = {
    create = "1h"
    update = "20m"
    delete = "20m"
  }
}