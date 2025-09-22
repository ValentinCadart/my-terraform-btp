terraform {
  required_version = ">= 1.8"

  required_providers {
    btp = {
        source  = "SAP/btp"
        version = "~> 1.16.1"
    }
    cloudfoundry = {
      source  = "cloudfoundry/cloudfoundry"
      version = "1.9.0"
    }
  }
}