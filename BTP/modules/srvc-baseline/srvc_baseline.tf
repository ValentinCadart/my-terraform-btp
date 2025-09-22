terraform {
  required_providers {
    btp = {
      source = "SAP/btp"
    }
  }
}

locals {
  service_name_prefix = lower(replace("${var.project_stage}-${var.project_name}", " ", "-"))
}

resource "btp_subaccount_entitlement" "business_application_studio_trial" {
  subaccount_id = var.subaccount_id
  service_name  = "sapappstudiotrial"
  plan_name     = "trial"
}

resource "btp_subaccount_entitlement" "cloud_identity_services_onboarding_default" {
  subaccount_id = var.subaccount_id
  service_name  = "sap-identity-services-onboarding"
  plan_name     = "default"
}

resource "btp_subaccount_entitlement" "cloud_identity_services_identity_application" {
  subaccount_id = var.subaccount_id
  service_name  = "identity"
  plan_name     = "application"
}

resource "btp_subaccount_entitlement" "hana_cloud_trial_connection" {
  subaccount_id = var.subaccount_id
  service_name  = "hana-cloud-trial"
  plan_name     = "hana-cloud-connection"
}

 resource "btp_subaccount_entitlement" "hana_cloud_trial_hana" {
  subaccount_id = var.subaccount_id
  service_name  = "hana-cloud-trial"
  plan_name     = "hana"
}

 resource "btp_subaccount_entitlement" "hana_cloud_trial_relational_data_lake" {
  subaccount_id = var.subaccount_id
  service_name  = "hana-cloud-trial"
  plan_name     = "relational-data-lake"
}

resource "btp_subaccount_entitlement" "hana_cloud_tools_trial_tools" {
  subaccount_id = var.subaccount_id
  service_name  = "hana-cloud-tools-trial"
  plan_name     = "tools"
}

resource "btp_subaccount_subscription" "business_application_studio_trial" {
  subaccount_id = var.subaccount_id
  app_name      = "sapappstudiotrial"
  plan_name     = "trial"
  depends_on    = [btp_subaccount_entitlement.business_application_studio_trial]
}

resource "btp_subaccount_subscription" "cloud_identity_services_onboarding_default" {
  subaccount_id = var.subaccount_id
  app_name      = "sap-identity-services-onboarding"
  plan_name     = "default"
  depends_on    = [btp_subaccount_entitlement.cloud_identity_services_onboarding_default]
}

resource "btp_subaccount_subscription" "hana_cloud_tools_trial_tools" {
  subaccount_id = var.subaccount_id
  app_name      = "hana-cloud-tools-trial"
  plan_name     = "tools"
  depends_on    = [btp_subaccount_entitlement.hana_cloud_tools_trial_tools]
}

data "btp_subaccount_service_plan" "hana_cloud_trial_hana" {
  subaccount_id = var.subaccount_id
  name          = "hana"
  offering_name = "hana-cloud-trial"
  depends_on    = [btp_subaccount_entitlement.hana_cloud_trial_hana]
}

resource "btp_subaccount_service_instance" "hana_cloud_trial_hana" {
  subaccount_id   = var.subaccount_id
  serviceplan_id  = data.btp_subaccount_service_plan.hana_cloud_trial_hana.id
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
                          organization_guid = "your-cf-org-id"
                          space_guid        = "your-space-guid"
                        }
                      ]
                    }
                  })
}