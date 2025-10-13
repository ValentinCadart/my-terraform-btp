resource "random_uuid" "uuid" {}

data "btp_globalaccount" "this" {}

locals {
    subaccount_name      = "${var.subaccount_stage} ${var.project_name}"
    subaccount_subdomain = join("-", [lower(replace("${var.subaccount_stage}-${var.project_name}", " ", "-")), random_uuid.uuid.result])
    beta_enabled         = var.subaccount_stage == "PROD" ? false : true
    subaccount_cf_org    = local.subaccount_subdomain
    service_name_prefix  = lower(replace("${var.project_stage}-${var.project_name}", " ", "-"))
}

resource "btp_subaccount" "project_subaccount" {
  name         = local.subaccount_name
  subdomain    = local.subaccount_subdomain
  region       = var.subaccount_region
  beta_enabled = local.beta_enabled
  labels = {
    "stage"      = [var.subaccount_stage]
  }
}

# Entitlement

resource "btp_subaccount_entitlement" "business_application_studio_trial" {
  subaccount_id = btp_subaccount.project_subaccount.id
  service_name  = "sapappstudiotrial"
  plan_name     = "trial"
}

resource "btp_subaccount_entitlement" "cloud_identity_services_onboarding_default" {
  subaccount_id = btp_subaccount.project_subaccount.id
  service_name  = "sap-identity-services-onboarding"
  plan_name     = "default"
}

resource "btp_subaccount_entitlement" "cloud_identity_services_identity_application" {
  subaccount_id = btp_subaccount.project_subaccount.id
  service_name  = "identity"
  plan_name     = "application"
}

resource "btp_subaccount_entitlement" "hana_cloud_trial_connection" {
  subaccount_id = btp_subaccount.project_subaccount.id
  service_name  = "hana-cloud-trial"
  plan_name     = "hana-cloud-connection"
}

 resource "btp_subaccount_entitlement" "hana_cloud_trial_hana" {
  subaccount_id = btp_subaccount.project_subaccount.id
  service_name  = "hana-cloud-trial"
  plan_name     = "hana"
}

 resource "btp_subaccount_entitlement" "hana_cloud_trial_relational_data_lake" {
  subaccount_id = btp_subaccount.project_subaccount.id
  service_name  = "hana-cloud-trial"
  plan_name     = "relational-data-lake"
}

resource "btp_subaccount_entitlement" "hana_cloud_tools_trial_tools" {
  subaccount_id = btp_subaccount.project_subaccount.id
  service_name  = "hana-cloud-tools-trial"
  plan_name     = "tools"
}

# Subscription

resource "btp_subaccount_subscription" "business_application_studio_trial" {
  subaccount_id = btp_subaccount.project_subaccount.id
  app_name      = "sapappstudiotrial"
  plan_name     = "trial"
  depends_on    = [btp_subaccount_entitlement.business_application_studio_trial]
}

resource "btp_subaccount_subscription" "cloud_identity_services_onboarding_default" {
  subaccount_id = btp_subaccount.project_subaccount.id
  app_name      = "sap-identity-services-onboarding"
  plan_name     = "default"
  depends_on    = [btp_subaccount_entitlement.cloud_identity_services_onboarding_default]
}

resource "btp_subaccount_subscription" "hana_cloud_tools_trial_tools" {
  subaccount_id = btp_subaccount.project_subaccount.id
  app_name      = "hana-cloud-tools-trial"
  plan_name     = "tools"
  depends_on    = [btp_subaccount_entitlement.hana_cloud_tools_trial_tools]
}

# Service plan

data "btp_subaccount_service_plan" "hana_cloud_trial_hana" {
  subaccount_id = btp_subaccount.project_subaccount.id
  name          = "hana"
  offering_name = "hana-cloud-trial"
  depends_on    = [btp_subaccount_entitlement.hana_cloud_trial_hana]
}

# Environment

data "btp_subaccount_environments" "all" {
  subaccount_id = btp_subaccount.project_subaccount.id
}

resource "terraform_data" "cf_landscape_label" {
  input = length(var.cf_landscape_label) > 0 ? var.cf_landscape_label : [for env in data.btp_subaccount_environments.all.values : env if env.service_name == "cloudfoundry" && env.environment_type == "cloudfoundry"][0].landscape_label
}

resource "btp_subaccount_entitlement" "cf_memory" {
  subaccount_id = btp_subaccount.project_subaccount.id 
  service_name  = "APPLICATION_RUNTIME"
  plan_name     = "MEMORY"
  amount        = 4
}

resource "btp_subaccount_environment_instance" "cloudfoundry" {
  subaccount_id    = btp_subaccount.project_subaccount.id
  name             = local.subaccount_cf_org
  environment_type = "cloudfoundry"
  service_name     = "cloudfoundry"
  plan_name        = "trial"
  landscape_label  = terraform_data.cf_landscape_label.output
  parameters = jsonencode({
    instance_name = local.subaccount_cf_org
  })
  depends_on       = [btp_subaccount_entitlement.cf_memory]
}

# Role assignment

# -------------------------------------------------------------------------------------------------- emergency_administrators

resource "btp_subaccount_role_collection_assignment" "emergency_adminitrators" {
  for_each             = toset(var.subaccount_emergency_admins)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "Subaccount Administrator"
  user_name            = each.value
}

# -------------------------------------------------------------------------------------------------- administrators

resource "btp_subaccount_role_collection_assignment" "administrators_subaccount_administrator" {
  for_each             = toset(var.subaccount_administrators)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "Subaccount Administrator"
  user_name            = each.value
}

resource "btp_subaccount_role_collection_assignment" "administrators_subaccount_service_administrator" {
  for_each             = toset(var.subaccount_administrators)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "Subaccount Service Administrator"
  user_name            = each.value
}

resource "btp_subaccount_role_collection_assignment" "administrators_cloud_connector_administrator" {
  for_each             = toset(var.subaccount_administrators)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "Cloud Connector Administrator"
  user_name            = each.value
}

resource "btp_subaccount_role_collection_assignment" "administrators_connectivity_and_destination_administrator" {
  for_each             = toset(var.subaccount_administrators)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "Connectivity and Destination Administrator"
  user_name            = each.value
}

resource "btp_subaccount_role_collection_assignment" "administrators_destination_administrator" {
  for_each             = toset(var.subaccount_administrators)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "Destination Administrator"
  user_name            = each.value
}

resource "btp_subaccount_role_collection_assignment" "administrators_business_application_studio_administrator" {
  for_each             = toset(var.subaccount_administrators)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "Business_Application_Studio_Administrator"
  user_name            = each.value
  depends_on           = [btp_subaccount_subscription.business_application_studio_trial]
}

resource "btp_subaccount_role_collection_assignment" "administrators_sap_hana_cloud_administrator" {
  for_each             = toset(var.subaccount_administrators)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "SAP HANA Cloud Administrator"
  user_name            = each.value
  depends_on           = [btp_subaccount_subscription.hana_cloud_tools_trial_tools]
}

resource "btp_subaccount_role_collection_assignment" "administrators_sap_hana_cloud_security_administrator" {
  for_each             = toset(var.subaccount_administrators)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "SAP HANA Cloud Security Administrator"
  user_name            = each.value
  depends_on           = [btp_subaccount_subscription.hana_cloud_tools_trial_tools]
}

# -------------------------------------------------------------------------------------------------- developers

resource "btp_subaccount_role_collection_assignment" "developers_subaccount_viewer" {
  for_each             = toset(var.subaccount_developers)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "Subaccount Viewer"
  user_name            = each.value
}

resource "btp_subaccount_role_collection_assignment" "developers_business_application_studio_developer" {
  for_each             = toset(var.subaccount_developers)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "Business_Application_Studio_Developer"
  user_name            = each.value
  depends_on           = [btp_subaccount_subscription.business_application_studio_trial]
}

resource "btp_subaccount_role_collection_assignment" "developers_sap_hana_cloud_viewer" {
  for_each             = toset(var.subaccount_developers)
  subaccount_id        = btp_subaccount.project_subaccount.id
  role_collection_name = "SAP HANA Cloud Viewer"
  user_name            = each.value
  depends_on           = [btp_subaccount_subscription.hana_cloud_tools_trial_tools]
}