variable "subaccount_id" {
  description = "The subaccount ID"
  type        = string
}

variable "hana_id" {
  description = "The hana ID"
  type        = string
}

variable "hana_password" {
  description = "The Hana DB instance admin password"
  type        = string
  sensitive   = true
}

variable "cf_org_id" {
  description = "The Cloud Foundry organization ID"
  type        = string
}

variable "cf_space_id" {
  description = "The Cloud Foundry space ID"
  type        = string
}

variable "db_exists" {
  description = "Boolean flag for the existence of the Hana DB instance"
  type        = bool
  default     = false
}