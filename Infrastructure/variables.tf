variable "globalaccount" {
  description = "Subdomain of the global account"
  type        = string
}

variable "subaccount_url" {
  description = "The SAP BTP subaccount URL"
  type        = string
}

variable "subaccount_emergency_admins" {
  type        = list(string)
  description = "List of emergency admins for the SAP BTP subaccount"
  default     = []
}

variable "subaccount_administrators" {
  type        = list(string)
  description = "List of administrators for the SAP BTP subaccount"
  default     = []
}

variable "subaccount_developers" {
  type        = list(string)
  description = "List of developers for the SAP BTP subaccount"
  default     = []
}

variable "cf_api_url" {
  description = "The Cloud Foundry API URL"
  type        = string
}

variable "cf_space_manager" {
  description = "The Cloud Foundry space manager"
  type        = string
  sensitive   = true
}

variable "cf_space_developer" {
  description = "The Cloud Foundry space developer"
  type        = string
  sensitive   = true
}

variable "hana_password" {
  description = "The Hana DB instance admin password"
  type        = string
  sensitive   = true
}