output "cf_space_url" {
  value       = "${var.subaccount_url}/org/${var.cf_org_id}/space/${cloudfoundry_space.project_space.id}/applications"
  description = "The Cloud Foundry space URL"
}

output "cf_space_id" {
  value       = cloudfoundry_space.project_space.id
  description = "The Cloud Foundry space id"
}