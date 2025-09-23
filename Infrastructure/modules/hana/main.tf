resource "btp_subaccount_service_instance" "hana_cloud_trial_hana" {
  subaccount_id   = var.subaccount_id
  serviceplan_id  = var.hana_id
  name            = "hana-db"
  parameters      = jsonencode({
                    data = {
                      memory = 16
                      storage = 80
                      vcpu = 1
                      # administrator = "DBADMIN"
                      systempassword = "Hana1234"
                      whitelistIPs = ["0.0.0.0/0"]
                      databaseMappings = [
                        {
                          organization_guid = var.cf_org_id
                          space_guid        = var.cf_space_id
                        }
                      ]
                    }
                  })
  timeouts = {
    create = "1h"
    update = "1h"
    delete = "20m"
  }
}